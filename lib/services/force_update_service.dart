import 'dart:async';
import 'dart:convert';
import 'dart:io' show File, HttpClient, HttpHeaders, FileMode, Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/services/notification_service.dart';

enum UpdateStatus { upToDate, optionalUpdate, forceUpdate, checkFailed }

// Added: paused state for pause/resume support
enum DownloadState { idle, downloading, paused, completed, failed, permissionRequired }

class UpdateInfo {
  final int versionCode;
  final String versionName;
  final String apkUrl;
  final String storeUrl;
  final bool isForceUpdate;
  final String message;
  final List<String> releaseNotes;
  final String apkSize;
  final bool isWebUpdate;

  const UpdateInfo({
    required this.versionCode,
    required this.versionName,
    required this.apkUrl,
    required this.storeUrl,
    required this.isForceUpdate,
    required this.message,
    required this.releaseNotes,
    this.apkSize = '51.8 MB',
    this.isWebUpdate = false,
  });

  factory UpdateInfo.fromJson(
    Map<String, dynamic> json, {
    required bool isIos,
    required bool isWeb,
  }) {
    List<String> extractNotes(dynamic rawNotes) {
      if (rawNotes is List) {
        return rawNotes.map((e) => e.toString().trim()).where((s) => s.isNotEmpty).toList();
      }
      if (rawNotes is String && rawNotes.trim().isNotEmpty) {
        return rawNotes.split(RegExp(r'\.\s+')).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      }
      return [];
    }

    // Resolve highlights from unified `changelog` entry first so UpdateBanner & WhatsNew stay synced
    List<String> resolveChangelogHighlights(String targetVer, int targetCode) {
      final rawChangelog = json['changelog'];
      if (rawChangelog is List && rawChangelog.isNotEmpty) {
        final entries = rawChangelog.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList();
        final match = entries.where((e) {
          final v = (e['version'] ?? '').toString().trim();
          final b = (e['buildNumber'] as num?)?.toInt() ?? 0;
          return (targetCode > 0 && b == targetCode) ||
              (targetVer.isNotEmpty && targetVer.split('+').first == v);
        }).firstOrNull ?? entries.first;

        final hl = extractNotes(match['highlights'] ?? match['summary']);
        if (hl.isNotEmpty) return hl;
      }
      return [];
    }

    if (isWeb) {
      final webData = json['web'] as Map<String, dynamic>?;
      if (webData != null) {
        final vCode = (webData['buildNumber'] as num?)?.toInt() ?? 0;
        final vName = (webData['version'] ?? AppConstants.appVersion).toString();
        final changelogNotes = resolveChangelogHighlights(vName, vCode);
        final rawNotes = webData['releaseNotes'] ?? json['releaseNotes'];
        final notes = changelogNotes.isNotEmpty ? changelogNotes : extractNotes(rawNotes);

        return UpdateInfo(
          versionCode: vCode,
          versionName: vName,
          apkUrl: '',
          storeUrl: '',
          isForceUpdate: false,
          message: 'A fresh web app update is available. Reload to get the latest features.',
          releaseNotes: notes,
          isWebUpdate: true,
        );
      }

      // If 'web' section is absent from update.json, web is up to date (do not compare Android APK versionCode)
      return const UpdateInfo(
        versionCode: 0,
        versionName: '',
        apkUrl: '',
        storeUrl: '',
        isForceUpdate: false,
        message: '',
        releaseNotes: [],
        isWebUpdate: true,
      );
    }

    final platformKey = isIos ? 'ios' : 'android';
    final nested = json[platformKey] as Map<String, dynamic>?;
    final data = nested ?? json;

    final vCode = (data['versionCode'] as num?)?.toInt() ??
        (data['latestVersionCode'] as num?)?.toInt() ??
        (data['latestBuild'] as num?)?.toInt() ??
        0;
    final vName = (data['versionName'] ?? data['latestVersion'] ?? '').toString();
    final changelogNotes = resolveChangelogHighlights(vName, vCode);
    final rawNotes = data['releaseNotes'] ?? json['releaseNotes'];
    final notes = changelogNotes.isNotEmpty ? changelogNotes : extractNotes(rawNotes);

    final downloadLink = (data['arm64DownloadUrl'] ??
            data['apkUrl'] ??
            data['downloadUrl'] ??
            (isIos ? data['iosUrl'] : null) ??
            '')
        .toString();
    final size = (data['arm64ApkSize'] ?? data['apkSize'] ?? '55.1 MB').toString();

    return UpdateInfo(
      versionCode: vCode,
      versionName: vName,
      apkUrl: downloadLink,
      storeUrl: (data['storeUrl'] ?? '').toString(),
      isForceUpdate: data['forceUpdate'] == true,
      message: 'Version ${vName.isNotEmpty ? vName : '?'} is ready to install.',
      releaseNotes: notes,
      apkSize: size.isNotEmpty && size != 'null' ? size : '55.1 MB',
      isWebUpdate: false,
    );
  }
}

class UpdateState {
  final UpdateStatus status;
  final UpdateInfo? info;
  final DownloadState downloadState;
  final double progress; // 0.0 to 1.0
  final int downloadedBytes;
  final int totalBytes;
  final String? errorMessage;
  final String? downloadedApkPath; // persists path after download completes

  const UpdateState({
    this.status = UpdateStatus.upToDate,
    this.info,
    this.downloadState = DownloadState.idle,
    this.progress = 0.0,
    this.downloadedBytes = 0,
    this.totalBytes = 0,
    this.errorMessage,
    this.downloadedApkPath,
  });

  UpdateState copyWith({
    UpdateStatus? status,
    UpdateInfo? info,
    DownloadState? downloadState,
    double? progress,
    int? downloadedBytes,
    int? totalBytes,
    String? errorMessage,
    String? downloadedApkPath,
    bool clearApkPath = false,
  }) {
    return UpdateState(
      status: status ?? this.status,
      info: info ?? this.info,
      downloadState: downloadState ?? this.downloadState,
      progress: progress ?? this.progress,
      downloadedBytes: downloadedBytes ?? this.downloadedBytes,
      totalBytes: totalBytes ?? this.totalBytes,
      errorMessage: errorMessage,
      downloadedApkPath: clearApkPath ? null : (downloadedApkPath ?? this.downloadedApkPath),
    );
  }
}

class ForceUpdateService extends Notifier<UpdateState> {
  static const _channel = MethodChannel('com.studylibrary.app/installer');
  static const _prefDismissedVersionKey = 'dismissed_update_version';
  static const _prefDismissedTimeKey = 'dismissed_update_time';
  static const _prefBgDownloadIdKey = 'bg_apk_download_id';
  static const _prefBgDownloadPathKey = 'bg_apk_download_path';
  static const _metadataUrl = '${TenantConfig.webBaseUrl}/update.json';

  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;

  // Active download tracking (for pause/resume & native background DownloadManager)
  bool _isPaused = false;
  HttpClient? _activeClient;
  int? _activeBgDownloadId;
  Timer? _bgPollTimer;

  @override
  UpdateState build() {
    Future.microtask(() => checkForUpdate());
    return const UpdateState();
  }

  Future<void> _initRemoteConfig() async {
    try {
      await _remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 15),
        minimumFetchInterval: const Duration(hours: 1),
      ));
      await _remoteConfig.setDefaults(const {
        'min_version_code': 1,
        'force_update': false,
      });
      await _remoteConfig.fetchAndActivate();
    } catch (_) { /* intentionally silent */ }
  }

  /// Returns the persistent APK file path (documents dir, not temp)
  Future<File> _getApkFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/studylibrary_update.apk');
  }

  /// Verifies that the remote APK file is actually reachable on the CDN/server before advertising an update.
  /// Prevents phantom updates and 404 download errors.
  static const String _libSpaceFleetConfigUrl =
      'https://firestore.googleapis.com/v1/projects/studyhub-saas-control-2026/databases/(default)/documents/app_config/default';

  Future<int?> _fetchFleetMinVersionCode() async {
    try {
      final res = await http
          .get(Uri.parse(_libSpaceFleetConfigUrl))
          .timeout(const Duration(seconds: 4));
      if (res.statusCode != 200) return null;
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      final fields = json['fields'] as Map<String, dynamic>?;
      final minField = fields?['minSupportedVersionCode'] as Map<String, dynamic>?;
      final raw = minField?['integerValue'] ?? minField?['doubleValue'];
      if (raw == null) return null;
      return int.tryParse(raw.toString());
    } catch (_) {
      return null;
    }
  }

  Future<bool> _verifyApkExists(String apkUrl) async {
    if (apkUrl.isEmpty || !apkUrl.startsWith('https://')) return false;
    try {
      final uri = Uri.parse(apkUrl);
      final response = await http.head(uri).timeout(const Duration(seconds: 10));
      if (response.statusCode >= 200 && response.statusCode < 400) {
        final cl = int.tryParse(response.headers['content-length'] ?? '') ?? 0;
        // If content-length is reported and under 1MB, it's not a valid APK binary
        if (cl > 0 && cl < 1024 * 1024) {
          if (kDebugMode) debugPrint('APK HEAD check: File size too small ($cl bytes). Suppressing.');
          return false;
        }
        return true;
      }
      if (kDebugMode) debugPrint('APK HEAD check returned HTTP ${response.statusCode}');
      return false;
    } catch (e) {
      if (kDebugMode) debugPrint('APK HEAD check error: $e');
      // On mobile networks (e.g. 4G/LTE), GitHub 302 redirects can sometimes timeout on HEAD.
      // If the link is an official GitHub release asset URL, don't suppress the update on connection jitter.
      if (apkUrl.contains('github.com') && apkUrl.contains('/releases/download/')) {
        return true;
      }
      return false;
    }
  }

  static const String _prefNotifiedVersionKey = 'notified_update_version_code';

  Future<void> _notifyAndroidUpdateAvailable(UpdateInfo updateInfo) async {
    if (kIsWeb || Platform.isIOS) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastNotified = prefs.getInt(_prefNotifiedVersionKey) ?? 0;
      if (lastNotified >= updateInfo.versionCode) return;

      await NotificationService.showNotification(
        title: '✨ New Smart Experience Ready (v${updateInfo.versionName})',
        body: 'Update now to explore the latest smart & intelligent library experience!',
        channelId: NotificationService.channelAnnouncements,
      );
      await prefs.setInt(_prefNotifiedVersionKey, updateInfo.versionCode);
    } catch (_) {
      // Never block update state on notification failure
    }
  }

  /// Check for updates with strict platform segregation and artifact verification.
  Future<void> checkForUpdate({bool manualCheck = false}) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final isIos = !kIsWeb && Platform.isIOS;
      final updateInfo = await _fetchUpdateMetadata(isIos: isIos, isWeb: kIsWeb);

      if (updateInfo == null) {
        if (manualCheck) {
          state = state.copyWith(
            status: UpdateStatus.checkFailed,
            errorMessage: 'Unable to connect to update server. Please check your internet connection.',
          );
        }
        return;
      }

      // ── WEB APP PLATFORM HANDLING ──────────────────────────────────────────
      // Web apps do NOT use APK installers or native package channels.
      if (kIsWeb) {
        if (updateInfo.versionCode <= 0) {
          state = state.copyWith(
            status: UpdateStatus.upToDate,
            info: updateInfo,
            errorMessage: manualCheck ? 'Web portal is running the latest version.' : null,
          );
          return;
        }

        // Check if user dismissed recently (24hr cooldown)
        final prefs = await SharedPreferences.getInstance();
        final dismissedVersion = prefs.getInt(_prefDismissedVersionKey) ?? 0;
        final dismissedTimeMs = prefs.getInt(_prefDismissedTimeKey) ?? 0;
        final now = DateTime.now().millisecondsSinceEpoch;

        final isCooldownActive = (dismissedVersion == updateInfo.versionCode) &&
            (now - dismissedTimeMs < const Duration(hours: 24).inMilliseconds);

        if (!manualCheck && isCooldownActive) {
          state = state.copyWith(status: UpdateStatus.upToDate, info: updateInfo);
          return;
        }

        // On web, compare client version code against the web manifest.
        // Fallback: On web, PackageInfo.fromPlatform() can fail on subroutes (e.g. /app/admin/home)
        // because version.json is requested relative to the subroute path, hitting index.html rewrites.
        // If packageInfo.buildNumber is empty or 0, fallback to current release build number (2073).
        final parsedWebCode = int.tryParse(packageInfo.buildNumber) ?? 0;
        final currentWebCode = parsedWebCode > 0 ? parsedWebCode : AppConstants.buildNumber;
        final hasNewerWebVersion = updateInfo.versionCode > currentWebCode;

        if (hasNewerWebVersion) {
          state = state.copyWith(
            status: UpdateStatus.optionalUpdate,
            info: updateInfo,
            errorMessage: null,
          );
        } else {
          state = state.copyWith(
            status: UpdateStatus.upToDate,
            info: updateInfo,
            errorMessage: manualCheck
                ? 'Web portal is running the latest version (v${updateInfo.versionName}).'
                : null,
          );
        }
        return;
      }

      // ── NATIVE MOBILE APP HANDLING (Android APK / iOS) ─────────────────────
      final currentVersionCode = int.tryParse(packageInfo.buildNumber) ?? 1;

      bool isRemoteForce = false;
      try {
        await _initRemoteConfig();
        final minVersionCode = _remoteConfig.getInt('min_version_code');
        final remoteForceUpdate = _remoteConfig.getBool('force_update');
        isRemoteForce = (remoteForceUpdate && currentVersionCode < minVersionCode);
      } catch (_) { /* intentionally silent */ }

      // LibSpace HQ central Fleet Version & Force Update control (public read-only doc).
      bool isFleetForce = false;
      try {
        final fleetMin = await _fetchFleetMinVersionCode();
        if (fleetMin != null && currentVersionCode < fleetMin) {
          isFleetForce = true;
        }
      } catch (_) { /* intentionally silent */ }

      final isForce = isRemoteForce ||
          isFleetForce ||
          (updateInfo.isForceUpdate && currentVersionCode < updateInfo.versionCode);

      final hasNewerVersion = _isNewerVersion(
        updateInfo.versionName,
        updateInfo.versionCode,
        packageInfo.version,
        currentVersionCode,
      );

      if (hasNewerVersion || isFleetForce) {
        // GHOST RELEASE PREVENTION:
        // Only trigger update banner if the actual APK binary is live and verified on the CDN/Download page.
        if (!isIos && updateInfo.apkUrl.isNotEmpty) {
          final apkExists = await _verifyApkExists(updateInfo.apkUrl);
          if (!apkExists) {
            if (kDebugMode) {
              debugPrint('Update announced (${updateInfo.versionName}), but APK binary is not reachable on CDN. Suppressing update banner.');
            }
            state = state.copyWith(
              status: UpdateStatus.upToDate,
              info: updateInfo,
              errorMessage: manualCheck
                  ? 'A new build v${updateInfo.versionName} has been announced, but the APK package is still being uploaded to the download page. Please check back shortly.'
                  : null,
            );
            return;
          }
          await _notifyAndroidUpdateAvailable(updateInfo);
        }

        if (isForce) {
          state = state.copyWith(
            status: UpdateStatus.forceUpdate,
            info: updateInfo,
            errorMessage: null,
          );
          return;
        }

        if (manualCheck) {
          state = state.copyWith(
            status: UpdateStatus.optionalUpdate,
            info: updateInfo,
            errorMessage: null,
          );
        } else {
          final prefs = await SharedPreferences.getInstance();
          final dismissedVersion = prefs.getInt(_prefDismissedVersionKey) ?? 0;
          final dismissedTimeMs = prefs.getInt(_prefDismissedTimeKey) ?? 0;
          final now = DateTime.now().millisecondsSinceEpoch;

          final isCooldownActive = (dismissedVersion == updateInfo.versionCode) &&
              (now - dismissedTimeMs < const Duration(hours: 24).inMilliseconds);

          if (!isCooldownActive) {
            final apkFile = await _getApkFile();
            if (await apkFile.exists()) {
              bool isValid = false;
              try {
                isValid = await _channel.invokeMethod<bool>('verifyApk', {'filePath': apkFile.path}) ?? false;
              } catch (_) { /* intentionally silent */ }

              if (isValid) {
                final fileSize = await apkFile.length();
                state = state.copyWith(
                  status: UpdateStatus.optionalUpdate,
                  info: updateInfo,
                  downloadState: DownloadState.completed,
                  downloadedApkPath: apkFile.path,
                  progress: 1.0,
                  downloadedBytes: fileSize,
                  totalBytes: fileSize,
                  errorMessage: null,
                );
                return;
              } else {
                try {
                  await apkFile.delete();
                } catch (_) { /* intentionally silent */ }
              }
            }
            state = state.copyWith(
              status: UpdateStatus.optionalUpdate,
              info: updateInfo,
              errorMessage: null,
            );
          }
        }
      } else {
        // App is already up to date!
        // GHOST / OBSOLETE APK CLEANUP:
        // If an old downloaded update APK is still on disk, delete it immediately
        // so it never causes phantom "ready to install" prompts.
        try {
          final apkFile = await _getApkFile();
          if (await apkFile.exists()) {
            await apkFile.delete();
          }
        } catch (_) { /* intentionally silent */ }

        state = state.copyWith(
          status: UpdateStatus.upToDate,
          info: updateInfo,
          downloadState: DownloadState.idle,
          clearApkPath: true,
          errorMessage: manualCheck
              ? 'You have the latest version of Study Library (v${packageInfo.version} build $currentVersionCode).'
              : null,
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Update check failed: $e');
      if (manualCheck) {
        state = state.copyWith(
          status: UpdateStatus.checkFailed,
          errorMessage: 'Failed to check for updates. Please verify your internet connection.',
        );
      } else {
        state = state.copyWith(status: UpdateStatus.upToDate);
      }
    }
  }

  /// Dismiss update card and reminders for 24 hours (does NOT clear downloaded APK path)
  Future<void> dismissLater() async {
    if (state.info != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_prefDismissedVersionKey, state.info!.versionCode);
      final now = DateTime.now().millisecondsSinceEpoch;
      await prefs.setInt(_prefDismissedTimeKey, now);
      await prefs.setInt('last_update_popup_time', now);
      final todayStr = '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}';
      await prefs.setString('last_update_popup_date', todayStr);
    }
    state = state.copyWith(status: UpdateStatus.upToDate);
  }

  /// Start or resume an APK download (Android native only)
  Future<void> startUpdate() async {
    if (kIsWeb) return;

    final info = state.info;
    if (info == null) return;

    // iOS: open App Store
    if (Platform.isIOS) {
      if (info.storeUrl.isNotEmpty) {
        final uri = Uri.tryParse(info.storeUrl);
        if (uri != null && await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      }
      return;
    }

    if (info.apkUrl.isEmpty || !info.apkUrl.startsWith('https://')) {
      state = state.copyWith(downloadState: DownloadState.failed, errorMessage: 'Invalid download link.');
      return;
    }

    // Check if already fully downloaded & valid
    final apkFile = await _getApkFile();
    if (await apkFile.exists()) {
      bool isValid = false;
      try {
        isValid = await _channel.invokeMethod<bool>('verifyApk', {'filePath': apkFile.path}) ?? false;
      } catch (_) { /* intentionally silent */ }

      if (isValid) {
        final fileSize = await apkFile.length();
        state = state.copyWith(
          downloadState: DownloadState.completed,
          downloadedApkPath: apkFile.path,
          progress: 1.0,
          downloadedBytes: fileSize,
          totalBytes: fileSize,
        );
        return;
      } else {
        try {
          await apkFile.delete();
        } catch (_) { /* intentionally silent */ }
      }
    }

    // Check permission
    try {
      final canInstall = await _channel.invokeMethod<bool>('canInstallPackages') ?? true;
      if (!canInstall) {
        state = state.copyWith(downloadState: DownloadState.permissionRequired);
        return;
      }
    } catch (_) { /* intentionally silent */ }

    _isPaused = false;
    if (!kIsWeb && Platform.isAndroid) {
      final startedBg = await _startBackgroundDownload(info.apkUrl, info.versionName);
      if (startedBg) return;
    }
    await _doDownload(apkFile, info.apkUrl, resumeFrom: 0);
  }

  /// Uses Android system DownloadManager so downloads continue cleanly even if user presses Back or locks screen.
  Future<bool> _startBackgroundDownload(String apkUrl, String versionName) async {
    try {
      final safeVer = versionName.replaceAll(RegExp(r'[^0-9A-Za-z._-]'), '_');
      final res = await _channel.invokeMethod<Map<dynamic, dynamic>>(
        'startBackgroundDownload',
        {
          'url': apkUrl,
          'fileName': 'StudyLibrary-$safeVer.apk',
          'title': 'Downloading Update v$versionName',
        },
      );
      if (res == null) return false;
      final downloadId = (res['downloadId'] as num?)?.toInt();
      final filePath = res['filePath']?.toString() ?? '';
      if (downloadId == null || downloadId <= 0 || filePath.isEmpty) return false;

      _activeBgDownloadId = downloadId;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_prefBgDownloadIdKey, downloadId);
      await prefs.setString(_prefBgDownloadPathKey, filePath);

      state = state.copyWith(
        downloadState: DownloadState.downloading,
        progress: 0.0,
        downloadedBytes: 0,
        errorMessage: null,
      );
      _pollBackgroundDownload(downloadId, filePath);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _pollBackgroundDownload(int downloadId, String filePath) {
    _bgPollTimer?.cancel();
    int zeroByteTicks = 0;
    _bgPollTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      try {
        final res = await _channel.invokeMethod<Map<dynamic, dynamic>>(
          'getDownloadStatus',
          {'downloadId': downloadId},
        );
        if (res == null) return;
        final status = res['status']?.toString() ?? 'unknown';
        final downloaded = (res['bytesDownloaded'] as num?)?.toInt() ?? 0;
        final total = (res['totalBytes'] as num?)?.toInt() ?? 0;
        final prog = total > 0 ? (downloaded / total).clamp(0.0, 1.0) : 0.0;

        if (status == 'running' || status == 'pending') {
          if (downloaded == 0) {
            zeroByteTicks++;
          } else {
            zeroByteTicks = 0;
          }
          // Auto-fallback: if Android DownloadManager stays stuck at 0 bytes for 10s,
          // cancel it and stream directly over HTTPS so the user never stares at 0%.
          if (zeroByteTicks >= 10) {
            timer.cancel();
            _bgPollTimer = null;
            _activeBgDownloadId = null;
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove(_prefBgDownloadIdKey);
            await prefs.remove(_prefBgDownloadPathKey);
            try {
              await _channel.invokeMethod('cancelBackgroundDownload', {'downloadId': downloadId});
            } catch (_) { /* intentionally silent */ }
            final info = state.info;
            if (info != null && info.apkUrl.isNotEmpty) {
              final fallbackFile = await _getApkFile();
              await _doDownload(fallbackFile, info.apkUrl, resumeFrom: 0);
            } else {
              state = state.copyWith(
                downloadState: DownloadState.failed,
                errorMessage: 'Download stalled. Tap to try again.',
              );
            }
            return;
          }
          state = state.copyWith(
            downloadState: DownloadState.downloading,
            progress: prog,
            downloadedBytes: downloaded,
            totalBytes: total,
          );
        } else if (status == 'paused') {
          state = state.copyWith(
            downloadState: DownloadState.paused,
            progress: prog,
            downloadedBytes: downloaded,
            totalBytes: total,
          );
        } else if (status == 'successful') {
          timer.cancel();
          _bgPollTimer = null;
          _activeBgDownloadId = null;
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove(_prefBgDownloadIdKey);
          await prefs.remove(_prefBgDownloadPathKey);
          state = state.copyWith(
            downloadState: DownloadState.completed,
            downloadedApkPath: filePath,
            progress: 1.0,
            downloadedBytes: total > 0 ? total : downloaded,
            totalBytes: total > 0 ? total : downloaded,
          );
        } else if (status == 'failed' || status == 'unknown') {
          timer.cancel();
          _bgPollTimer = null;
          _activeBgDownloadId = null;
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove(_prefBgDownloadIdKey);
          await prefs.remove(_prefBgDownloadPathKey);
          state = state.copyWith(
            downloadState: DownloadState.failed,
            errorMessage: 'Download failed. Tap to try again.',
          );
        }
      } catch (_) {
        // Keep polling transiently if channel call glitches while backgrounding
      }
    });
  }

  /// Pause an active download
  void pauseUpdate() {
    _isPaused = true;
    _activeClient?.close(force: true);
    _activeClient = null;
    state = state.copyWith(downloadState: DownloadState.paused);
  }

  /// Cancel an active or paused download, delete partial file, and reset to idle
  Future<void> cancelUpdate() async {
    _isPaused = true;
    _bgPollTimer?.cancel();
    _bgPollTimer = null;
    if (_activeBgDownloadId != null && !kIsWeb && Platform.isAndroid) {
      try {
        await _channel.invokeMethod('cancelBackgroundDownload', {'downloadId': _activeBgDownloadId});
      } catch (_) { /* intentionally silent */ }
      _activeBgDownloadId = null;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedId = prefs.getInt(_prefBgDownloadIdKey);
      if (savedId != null && !kIsWeb && Platform.isAndroid) {
        try {
          await _channel.invokeMethod('cancelBackgroundDownload', {'downloadId': savedId});
        } catch (_) { /* intentionally silent */ }
      }
      await prefs.remove(_prefBgDownloadIdKey);
      await prefs.remove(_prefBgDownloadPathKey);
    } catch (_) { /* intentionally silent */ }
    _activeClient?.close(force: true);
    _activeClient = null;
    try {
      final apkFile = await _getApkFile();
      if (await apkFile.exists()) {
        await apkFile.delete();
      }
    } catch (_) { /* intentionally silent */ }
    state = state.copyWith(
      downloadState: DownloadState.idle,
      progress: 0.0,
      downloadedBytes: 0,
      clearApkPath: true,
      errorMessage: null,
    );
  }

  /// Resume a paused download
  Future<void> resumeUpdate() async {
    final info = state.info;
    if (info == null || kIsWeb) return;

    _isPaused = false;
    final apkFile = await _getApkFile();
    final resumeFrom = await apkFile.exists() ? await apkFile.length() : 0;

    state = state.copyWith(downloadState: DownloadState.downloading);
    await _doDownload(apkFile, info.apkUrl, resumeFrom: resumeFrom);
  }

  Future<void> _doDownload(File apkFile, String apkUrl, {required int resumeFrom}) async {
    state = state.copyWith(
      downloadState: DownloadState.downloading,
      progress: resumeFrom > 0 ? (state.totalBytes > 0 ? resumeFrom / state.totalBytes : 0.0) : 0.0,
      downloadedBytes: resumeFrom,
      errorMessage: null,
    );

    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 15);
      _activeClient = client;

      final request = await client.getUrl(Uri.parse(apkUrl));

      if (resumeFrom > 0) {
        request.headers.set(HttpHeaders.rangeHeader, 'bytes=$resumeFrom-');
      }

      final response = await request.close();

      if (response.statusCode != 200 && response.statusCode != 206) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final isResumed = response.statusCode == 206 && resumeFrom > 0;
      final effectiveResumeFrom = isResumed ? resumeFrom : 0;
      final contentLength = response.contentLength;
      final totalBytes = effectiveResumeFrom + (contentLength > 0 ? contentLength : 0);
      int received = effectiveResumeFrom;

      final sink = apkFile.openWrite(mode: isResumed ? FileMode.append : FileMode.write);
      var lastEmitAt = DateTime.fromMillisecondsSinceEpoch(0);
      double lastEmitProgress = -1;

      await for (final chunk in response) {
        if (_isPaused) {
          await sink.flush();
          await sink.close();
          return;
        }
        sink.add(chunk);
        received += chunk.length;

        final prog = totalBytes > 0 ? (received / totalBytes).clamp(0.0, 1.0) : 0.0;
        final now = DateTime.now();
        if (now.difference(lastEmitAt).inMilliseconds >= 150 ||
            (prog - lastEmitProgress).abs() >= 0.01) {
          lastEmitAt = now;
          lastEmitProgress = prog;
          state = state.copyWith(
            progress: prog,
            downloadedBytes: received,
            totalBytes: totalBytes,
          );
        }
      }

      await sink.flush();
      await sink.close();
      client.close();
      _activeClient = null;

      state = state.copyWith(
        downloadState: DownloadState.completed,
        downloadedApkPath: apkFile.path,
        progress: 1.0,
        downloadedBytes: received,
        totalBytes: totalBytes > 0 ? totalBytes : received,
      );
    } catch (e) {
      if (_isPaused) return;
      _activeClient = null;
      state = state.copyWith(
        downloadState: DownloadState.failed,
        errorMessage: 'Download failed. Tap to try again.',
      );
    }
  }

  /// Install the already-downloaded APK
  Future<void> installUpdate() async {
    if (kIsWeb) return;

    final path = state.downloadedApkPath;
    if (path == null || path.isEmpty) {
      state = state.copyWith(downloadState: DownloadState.idle, clearApkPath: true);
      return;
    }
    final file = File(path);
    if (!await file.exists()) {
      state = state.copyWith(downloadState: DownloadState.idle, clearApkPath: true);
      return;
    }

    try {
      final canInstall = await _channel.invokeMethod<bool>('canInstallPackages') ?? true;
      if (!canInstall) {
        state = state.copyWith(downloadState: DownloadState.permissionRequired);
        await requestInstallPermission();
        return;
      }
    } catch (_) { /* intentionally silent */ }

    try {
      final isValid = await _channel.invokeMethod<bool>('verifyApk', {'filePath': path}) ?? false;
      if (!isValid) {
        try {
          await file.delete();
        } catch (_) { /* intentionally silent */ }
        state = state.copyWith(
          downloadState: DownloadState.failed,
          errorMessage: 'Downloaded file was incomplete. Please tap to re-download.',
          clearApkPath: true,
        );
        return;
      }
    } catch (_) { /* intentionally silent */ }

    await _installApk(path);
  }

  Future<void> requestInstallPermission() async {
    if (kIsWeb) return;
    try {
      await _channel.invokeMethod('openInstallPermissionSettings');
      state = state.copyWith(downloadState: DownloadState.idle);
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> _installApk(String filePath) async {
    if (kIsWeb) return;
    try {
      await _channel.invokeMethod('installApk', {'filePath': filePath});
    } catch (e) {
      state = state.copyWith(
        downloadState: DownloadState.failed,
        errorMessage: 'Could not open package installer: $e',
      );
    }
  }

  Future<UpdateInfo?> _fetchUpdateMetadata({required bool isIos, required bool isWeb}) async {
    try {
      final cacheBustedUrl = '$_metadataUrl?t=${DateTime.now().millisecondsSinceEpoch}';
      final response = await http.get(
        Uri.parse(cacheBustedUrl),
        headers: {
          'Cache-Control': 'no-cache, no-store, must-revalidate',
          'Pragma': 'no-cache',
        },
      ).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return UpdateInfo.fromJson(json, isIos: isIos, isWeb: isWeb);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Fetch update metadata error: $e');
    }
    return null;
  }

  static bool _isNewerVersion(
    String remoteVer,
    int remoteCode,
    String localVer,
    int localCode,
  ) {
    // 1. Unified single-APK builds (versionCode >= 4000) compare directly without modulo-1000 rollover risk.
    //    Legacy split-ABI builds (< 4000, e.g. 1064, 2064, 3064) normalize via % 1000.
    final int normRemote;
    final int normLocal;
    if (remoteCode >= 4000 && localCode >= 4000) {
      normRemote = remoteCode;
      normLocal = localCode;
    } else {
      normRemote = remoteCode >= 1000 ? (remoteCode % 1000) : remoteCode;
      normLocal = localCode >= 1000 ? (localCode % 1000) : localCode;
    }

    // Primary rule for Android APKs: versionCode
    if (normRemote > normLocal) return true;
    if (normRemote < normLocal) return false;

    // If both version codes are valid and equal, they are the EXACT SAME build: definitely NOT newer!
    if (normRemote > 0 && normLocal > 0 && normRemote == normLocal) {
      return false;
    }

    // 2. Semantic version fallback (e.g. if version codes are 0 or not populated)
    // CRITICAL FIX: Strip build metadata (+64) and prerelease tags (-beta) before parsing!
    // Without this, "1.5.50+64".replaceAll(RegExp(r'\D'), '') turns into 5064,
    // which caused false positive comparisons (5064 > 50) on already updated devices!
    final cleanRemote = remoteVer.split('+').first.split('-').first.trim();
    final cleanLocal = localVer.split('+').first.split('-').first.trim();

    try {
      final r = cleanRemote.split('.').map((s) => int.tryParse(s.replaceAll(RegExp(r'\D'), '')) ?? 0).toList();
      final l = cleanLocal.split('.').map((s) => int.tryParse(s.replaceAll(RegExp(r'\D'), '')) ?? 0).toList();
      for (int i = 0; i < 3; i++) {
        final rPart = i < r.length ? r[i] : 0;
        final lPart = i < l.length ? l[i] : 0;
        if (rPart > lPart) return true;
        if (rPart < lPart) return false;
      }
    } catch (_) { /* intentionally silent */ }

    return false;
  }
}

final updateServiceProvider =
    NotifierProvider<ForceUpdateService, UpdateState>(ForceUpdateService.new);

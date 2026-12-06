import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:study_library/core/providers/library_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/validators/gov_id_validator.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/core/widgets/in_app_pdf_viewer.dart';
import 'package:study_library/core/widgets/id_card_scanner_dialog.dart';
import 'package:study_library/core/widgets/styled_document_image.dart';
import 'package:study_library/core/widgets/zoomable_document_viewport.dart';
import 'package:study_library/core/error/error_handler.dart';
import 'package:study_library/features/registration/data/ocr_parser.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/services/document_picker_service.dart';
import 'package:study_library/services/ocr_service.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/duplicate_detection_service.dart';

/// Professional Admin Document Studio for viewing, modifying, re-uploading,
/// cropping/rotating, filtering, and watermarking Government IDs.
class AdminDocumentStudioDialog extends StatefulWidget {
  final String documentTitle;
  final String imageUrl;
  final String? backImageUrl;
  final String initialGovIdType;
  final String initialGovIdNumber;
  final String libraryId;
  final String? requestId;
  final String? studentId;
  final String? initialFilterMode;
  final bool? initialShowWatermark;
  final int? initialQuarterTurns;
  final bool initialKycVerified;
  final bool initialShowBackSide;
  final VoidCallback? onDocumentUpdated;

  const AdminDocumentStudioDialog({
    super.key,
    required this.documentTitle,
    required this.imageUrl,
    this.backImageUrl,
    required this.initialGovIdType,
    required this.initialGovIdNumber,
    required this.libraryId,
    this.requestId,
    this.studentId,
    this.initialFilterMode,
    this.initialShowWatermark,
    this.initialQuarterTurns,
    this.initialKycVerified = false,
    this.initialShowBackSide = false,
    this.onDocumentUpdated,
  });

  static Future<void> show(
    BuildContext context, {
    required String documentTitle,
    required String imageUrl,
    String? backImageUrl,
    required String initialGovIdType,
    required String initialGovIdNumber,
    required String libraryId,
    String? requestId,
    String? studentId,
    String? initialFilterMode,
    bool? initialShowWatermark,
    int? initialQuarterTurns,
    bool initialKycVerified = false,
    bool initialShowBackSide = false,
    VoidCallback? onDocumentUpdated,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AdminDocumentStudioDialog(
        documentTitle: documentTitle,
        imageUrl: imageUrl,
        backImageUrl: backImageUrl,
        initialGovIdType: initialGovIdType,
        initialGovIdNumber: initialGovIdNumber,
        libraryId: libraryId,
        requestId: requestId,
        studentId: studentId,
        initialFilterMode: initialFilterMode,
        initialShowWatermark: initialShowWatermark,
        initialQuarterTurns: initialQuarterTurns,
        initialKycVerified: initialKycVerified,
        initialShowBackSide: initialShowBackSide,
        onDocumentUpdated: onDocumentUpdated,
      ),
    );
  }

  @override
  State<AdminDocumentStudioDialog> createState() => _AdminDocumentStudioDialogState();
}

class _AdminDocumentStudioDialogState extends State<AdminDocumentStudioDialog> {
  late String _currentImageUrl;
  String? _currentBackImageUrl;
  bool _showingBackSide = false;

  int _quarterTurns = 0;
  DocumentFilterMode _filterMode = DocumentFilterMode.original;
  bool _showWatermark = true;
  late bool _kycVerified = widget.initialKycVerified;

  // In-line ID correction
  late GovIdType _selectedType;
  late final TextEditingController _idNumberController;
  bool _isSavingDetails = false;
  bool _isUploadingNewImage = false;
  bool _isOcrScanning = false;
  bool _isEditorExpanded = true;
  bool _isToolsExpanded = true;
  bool _isFullscreenPreview = false;
  String? _inlineStatusMessage;
  bool _inlineStatusIsError = false;
  final GlobalKey _viewportBoundaryKey = GlobalKey();

  static DocumentFilterMode _parseFilterMode(String? mode) =>
      DocumentFilterUtils.parseFilterMode(mode);

  String get _prefKey => 'doc_studio_${widget.studentId ?? widget.requestId ?? widget.imageUrl.hashCode}';

  @override
  void initState() {
    super.initState();
    _currentImageUrl = widget.imageUrl;
    _currentBackImageUrl = widget.backImageUrl;
    _showingBackSide = widget.initialShowBackSide && (_currentBackImageUrl?.isNotEmpty == true);

    if (widget.initialFilterMode != null) {
      _filterMode = _parseFilterMode(widget.initialFilterMode);
    }
    if (widget.initialShowWatermark != null) {
      _showWatermark = widget.initialShowWatermark!;
    }
    if (widget.initialQuarterTurns != null) {
      _quarterTurns = widget.initialQuarterTurns! % 4;
    }

    final rawType = widget.initialGovIdType.toLowerCase();
    _selectedType = GovIdType.values.firstWhere(
      (t) => t.name.toLowerCase() == rawType ||
             (rawType.contains('dl') && t == GovIdType.drivingLicence) ||
             (rawType.contains('voter') && t == GovIdType.voterId) ||
             (rawType.contains('pass') && t == GovIdType.passport),
      orElse: () => GovIdType.aadhaar,
    );

    final decryptedInitialId = EncryptionService.safeDecryptGovId(
      widget.initialGovIdNumber,
      widget.libraryId,
    );
    _idNumberController = TextEditingController(
      text: GovIdValidator.format(_selectedType, decryptedInitialId),
    );

    // Audit log document inspection
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: widget.requestId != null ? AuditEntity.request : AuditEntity.student,
      libraryId: widget.libraryId,
      entityId: widget.requestId ?? widget.studentId ?? 'unknown',
      details: {
        'action': 'VIEW_GOV_ID_DOCUMENT',
        'docType': _selectedType.name,
      },
    ).ignore();

    _loadPersistedPreferences();
  }

  Future<void> _loadPersistedPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _prefKey;
      final cachedFilter = prefs.getString('${key}_filter');
      final cachedWatermark = prefs.getBool('${key}_watermark');
      final cachedRotation = prefs.getInt('${key}_rotation');

      if (mounted && (cachedFilter != null || cachedWatermark != null || cachedRotation != null)) {
        setState(() {
          if (cachedFilter != null) _filterMode = _parseFilterMode(cachedFilter);
          if (cachedWatermark != null) _showWatermark = cachedWatermark;
          if (cachedRotation != null) _quarterTurns = cachedRotation % 4;
        });
      }

      // Check Firestore for remote saved preferences if identifiers are available
      if (widget.libraryId.isNotEmpty && (widget.studentId != null || widget.requestId != null)) {
        DocumentSnapshot<Map<String, dynamic>>? snap;
        if (widget.studentId != null) {
          snap = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(widget.libraryId)
              .collection('students')
              .doc(widget.studentId)
              .get();
        } else if (widget.requestId != null) {
          snap = await FirebaseFirestore.instance
              .collection('libraries')
              .doc(widget.libraryId)
              .collection('requests')
              .doc(widget.requestId)
              .get();
        }

        if (snap != null && snap.exists && mounted) {
          final data = snap.data();
          if (data != null) {
            final remoteFilter = data['govIdFilterMode'] as String? ??
                (data['studentData'] is Map ? (data['studentData'] as Map)['govIdFilterMode'] as String? : null);
            final remoteWatermark = data['govIdShowWatermark'] as bool? ??
                (data['studentData'] is Map ? (data['studentData'] as Map)['govIdShowWatermark'] as bool? : null);
            final remoteRotation = (data['govIdRotation'] as num?)?.toInt() ??
                (data['studentData'] is Map ? ((data['studentData'] as Map)['govIdRotation'] as num?)?.toInt() : null);
            final remoteKycVerified = data['kycVerified'] as bool? ??
                (data['studentData'] is Map ? (data['studentData'] as Map)['kycVerified'] as bool? : null);

            if (remoteFilter != null || remoteWatermark != null || remoteRotation != null || remoteKycVerified != null) {
              setState(() {
                if (remoteFilter != null) _filterMode = _parseFilterMode(remoteFilter);
                if (remoteWatermark != null) _showWatermark = remoteWatermark;
                if (remoteRotation != null) _quarterTurns = remoteRotation % 4;
                if (remoteKycVerified != null) _kycVerified = remoteKycVerified;
              });

              if (remoteFilter != null) await prefs.setString('${key}_filter', remoteFilter);
              if (remoteWatermark != null) await prefs.setBool('${key}_watermark', remoteWatermark);
              if (remoteRotation != null) await prefs.setInt('${key}_rotation', remoteRotation % 4);
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Error loading document studio preferences: $e');
    }
  }

  Future<void> _persistPreferences({
    DocumentFilterMode? filterMode,
    bool? showWatermark,
    int? quarterTurns,
  }) async {
    final f = filterMode ?? _filterMode;
    final w = showWatermark ?? _showWatermark;
    final r = quarterTurns ?? _quarterTurns;

    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _prefKey;
      await prefs.setString('${key}_filter', f.name);
      await prefs.setBool('${key}_watermark', w);
      await prefs.setInt('${key}_rotation', r);

      final updates = <String, dynamic>{
        'govIdFilterMode': f.name,
        'govIdShowWatermark': w,
        'govIdRotation': r,
      };

      if (widget.requestId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          ...updates,
          'studentData': updates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      if (widget.studentId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .set({
          ...updates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      widget.onDocumentUpdated?.call();
    } catch (e) {
      debugPrint('Error persisting document studio preferences: $e');
      if (mounted) {
        setState(() {
          _inlineStatusMessage = 'Could not sync studio changes: ${ErrorHandler.handleError(e)}';
          _inlineStatusIsError = true;
        });
      }
    }
  }

  Future<void> _toggleKycVerified(bool verified) async {
    setState(() => _kycVerified = verified);
    final verifier = FirebaseAuth.instance.currentUser?.email ??
        FirebaseAuth.instance.currentUser?.displayName ??
        'Admin';
    final kycUpdates = <String, dynamic>{
      'kycVerified': verified,
      'kycVerifiedAt': verified ? DateTime.now().toIso8601String() : null,
      'kycVerifiedBy': verified ? verifier : null,
    };

    try {
      if (widget.requestId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          ...kycUpdates,
          'studentData': kycUpdates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
      if (widget.studentId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .set({
          ...kycUpdates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        if (verified) {
          AppNotificationService.sendNotification(
            libraryId: widget.libraryId,
            title: 'KYC Verified ✅',
            body: 'Your government ID verification has been approved.',
            type: 'general',
            targetRole: 'student',
            targetUserId: widget.studentId,
            actionRoute: '/student/profile',
          ).ignore();
        }
      }
      widget.onDocumentUpdated?.call();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              verified
                  ? 'KYC marked as Verified by $verifier'
                  : 'KYC verification cleared (Pending Review)',
            ),
            backgroundColor: verified ? Colors.green.shade700 : Colors.amber.shade800,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error updating KYC status: $e');
    }
  }

  @override
  void dispose() {
    _idNumberController.dispose();
    super.dispose();
  }

  void _rotateClockwise() {
    HapticFeedback.selectionClick();
    final nextTurns = (_quarterTurns + 1) % 4;
    setState(() {
      _quarterTurns = nextTurns;
    });
    _persistPreferences(quarterTurns: nextTurns);
  }

  Future<void> _runOcrScanAndFix(String activeUrl) async {
    if (_isOcrScanning) return;
    HapticFeedback.selectionClick();
    setState(() => _isOcrScanning = true);
    try {
      Uint8List? bytes;
      final trimmed = activeUrl.trim();
      if (trimmed.startsWith('data:') && trimmed.contains(',')) {
        bytes = base64Decode(trimmed.split(',').last);
      } else if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
        final resp = await http.get(Uri.parse(trimmed));
        if (resp.statusCode >= 200 && resp.statusCode < 300) {
          bytes = resp.bodyBytes;
        }
      }

      if (bytes != null && bytes.isNotEmpty) {
        final ocr = OcrService();
        final isPdf = DocumentPickerService.isPdf(trimmed);
        final qrString = isPdf ? null : await ocr.decodeQrBytes(bytes);
        final rawText = isPdf ? await ocr.extractPdfText(bytes) : await ocr.processImageBytes(bytes);
        final qrParsed = await QrIdParser.parseQrStringAsync(qrString);
        final detectedType = qrParsed?.type ?? OcrParser.detectGovIdType(rawText);
        final parsed = await OcrParser.parseUnifiedAsync(
          qrString: qrString,
          rawText: rawText,
          preferredType: detectedType,
        );

        if (parsed.idNumber != null && parsed.idNumber!.trim().isNotEmpty && mounted) {
          setState(() {
            _selectedType = detectedType;
            _idNumberController.text = GovIdValidator.format(_selectedType, parsed.idNumber!);
            _isOcrScanning = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('OCR detected ${_selectedType.displayName}: ${_idNumberController.text} — tap Save ID to apply.'),
              backgroundColor: const Color(0xFF059669),
              behavior: SnackBarBehavior.floating,
            ),
          );
          return;
        }
      }

      if (!mounted) return;
      setState(() => _isOcrScanning = false);
      await IdCardScannerDialog.show(
        context,
        initialType: _selectedType,
        onScanned: (result) {
          if (!mounted) return;
          setState(() {
            _selectedType = result.detectedType;
            if (result.idNumber?.isNotEmpty == true) {
              _idNumberController.text = GovIdValidator.format(result.detectedType, result.idNumber!);
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result.idNumber?.isNotEmpty == true
                    ? 'OCR scanned ${result.detectedType.displayName}: ${_idNumberController.text}'
                    : 'Scan complete — please review ID number and tap Save ID.',
              ),
              backgroundColor: const Color(0xFF059669),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isOcrScanning = false);
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'gov_id');
      }
    }
  }

  Future<void> _reuploadDocument({bool isBackSide = false}) async {
    final doc = await DocumentPickerService.pickDocument(
      context: context,
    );
    if (doc == null || !mounted) return;

    final dataUrl = doc.dataUrl;

    if (isBackSide &&
        DuplicateDetectionService.isDuplicateBackDocument(
          frontUrl: _currentImageUrl,
          backUrl: dataUrl,
        )) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            DuplicateDetectionService.duplicateBackUserMessage(
              docTypeName: _selectedType.displayName,
            ),
          ),
          backgroundColor: Colors.amber.shade800,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isUploadingNewImage = true);

    try {
      final key = isBackSide ? 'govIdBackImageUrl' : 'govIdImageUrl';
      final fieldUpdates = <String, dynamic>{
        key: dataUrl,
        if (isBackSide) 'govIdBackDataUrl': dataUrl else 'govIdDataUrl': dataUrl,
        if (isBackSide) 'govIdBackFileName': doc.fileName else 'govIdFileName': doc.fileName,
      };

      if (widget.requestId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          key: dataUrl,
          'studentData': fieldUpdates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      if (widget.studentId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .set(fieldUpdates, SetOptions(merge: true));
      }

      setState(() {
        if (isBackSide) {
          _currentBackImageUrl = dataUrl;
        } else {
          _currentImageUrl = dataUrl;
        }
      });

      widget.onDocumentUpdated?.call();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.greenAccent, size: 20),
                const SizedBox(width: 8),
                Text('${isBackSide ? "Back" : "Front"} document updated successfully!'),
              ],
            ),
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'gov_id');
      }
    } finally {
      if (mounted) setState(() => _isUploadingNewImage = false);
    }
  }

  Future<void> _deleteDocument({
    required bool isBackSide,
    bool skipConfirm = false,
  }) async {
    if (!skipConfirm) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Remove ${isBackSide ? "Back" : "Front"} ID Document?'),
          content: Text(
            isBackSide
                ? 'This will remove the Back ID copy from this profile and free up database storage.'
                : 'This will remove the Front ID image from this profile. You can re-upload anytime.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Remove'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _isUploadingNewImage = true);
    try {
      final deletePayload = <String, dynamic>{
        if (isBackSide) ...{
          'govIdBackImageUrl': FieldValue.delete(),
          'govIdBackDataUrl': FieldValue.delete(),
          'govIdBackFileName': FieldValue.delete(),
        } else ...{
          'govIdImageUrl': FieldValue.delete(),
          'govIdDataUrl': FieldValue.delete(),
          'govIdFileName': FieldValue.delete(),
        },
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (widget.requestId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          if (isBackSide) 'govIdBackImageUrl': FieldValue.delete() else 'govIdImageUrl': FieldValue.delete(),
          'studentData': deletePayload,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      if (widget.studentId != null && widget.libraryId.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .update(deletePayload);
      }

      if (!mounted) return;
      setState(() {
        if (isBackSide) {
          _currentBackImageUrl = null;
          if (_showingBackSide && _currentImageUrl.isNotEmpty) {
            _showingBackSide = false;
          }
        } else {
          _currentImageUrl = '';
        }
      });

      widget.onDocumentUpdated?.call();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${isBackSide ? "Back" : "Front"} ID document removed.'),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'document');
      }
    } finally {
      if (mounted) setState(() => _isUploadingNewImage = false);
    }
  }

  Future<void> _saveIdDetails() async {
    final clean = _idNumberController.text.trim();
    if (clean.isNotEmpty) {
      final validationError = GovIdValidator.validate(_selectedType, clean, isRequired: false);
      if (validationError != null) {
        setState(() {
          _inlineStatusMessage = validationError;
          _inlineStatusIsError = true;
        });
        return;
      }
    }

    setState(() {
      _isSavingDetails = true;
      _inlineStatusMessage = null;
    });

    try {
      final encryptedId = clean.isNotEmpty ? EncryptionService.encryptGovId(clean, widget.libraryId) : '';

      if (widget.requestId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          'govIdType': _selectedType.name,
          'govIdNumber': encryptedId,
          'govIdFilterMode': _filterMode.name,
          'govIdShowWatermark': _showWatermark,
          'govIdRotation': _quarterTurns,
          'kycVerified': _kycVerified,
          'studentData': {
            'govIdType': _selectedType.name,
            'govIdNumber': encryptedId,
            'govIdFilterMode': _filterMode.name,
            'govIdShowWatermark': _showWatermark,
            'govIdRotation': _quarterTurns,
            'kycVerified': _kycVerified,
          },
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      if (widget.studentId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .set({
          'govIdType': _selectedType.name,
          'govIdNumber': encryptedId,
          'govIdFilterMode': _filterMode.name,
          'govIdShowWatermark': _showWatermark,
          'govIdRotation': _quarterTurns,
          'kycVerified': _kycVerified,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      await _persistPreferences();

      widget.onDocumentUpdated?.call();

      if (mounted) {
        setState(() {
          _inlineStatusMessage = 'All studio settings, filters, rotation & ID details saved!';
          _inlineStatusIsError = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _inlineStatusMessage = 'Save failed: ${e.toString().replaceFirst('Exception: ', '')}';
          _inlineStatusIsError = true;
        });
      }
    } finally {
      if (mounted) setState(() => _isSavingDetails = false);
    }
  }

  Future<void> _bakeAndSaveImage() async {
    final activeUrl = _showingBackSide && _currentBackImageUrl != null
        ? _currentBackImageUrl!
        : _currentImageUrl;
    if (activeUrl.trim().isEmpty || DocumentPickerService.isPdf(activeUrl)) {
      setState(() {
        _inlineStatusMessage = 'Bake & Save applies to image documents only.';
        _inlineStatusIsError = true;
      });
      return;
    }

    final boundary = _viewportBoundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;

    setState(() {
      _isUploadingNewImage = true;
      _inlineStatusMessage = null;
    });

    try {
      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) throw Exception('Failed to render edited image');
      final pngBytes = byteData.buffer.asUint8List();

      // Compress to JPEG so baked document stays well below Firestore's 1 MB doc limit
      String dataUrl;
      final decoded = img.decodePng(pngBytes);
      if (decoded != null) {
        final resized = decoded.width > 1200 ? img.copyResize(decoded, width: 1200) : decoded;
        final jpgBytes = img.encodeJpg(resized, quality: 78);
        dataUrl = 'data:image/jpeg;base64,${base64Encode(jpgBytes)}';
      } else {
        dataUrl = 'data:image/png;base64,${base64Encode(pngBytes)}';
      }

      final key = _showingBackSide ? 'govIdBackImageUrl' : 'govIdImageUrl';
      final fieldUpdates = <String, dynamic>{
        key: dataUrl,
        if (_showingBackSide) 'govIdBackDataUrl': dataUrl else 'govIdDataUrl': dataUrl,
        'govIdFilterMode': DocumentFilterMode.original.name,
        'govIdRotation': 0,
      };

      if (widget.requestId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('requests')
            .doc(widget.requestId)
            .set({
          key: dataUrl,
          'govIdFilterMode': DocumentFilterMode.original.name,
          'govIdRotation': 0,
          'studentData': fieldUpdates,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      if (widget.studentId != null) {
        await FirebaseFirestore.instance
            .collection('libraries')
            .doc(widget.libraryId)
            .collection('students')
            .doc(widget.studentId)
            .set(fieldUpdates, SetOptions(merge: true));
      }

      final prefs = await SharedPreferences.getInstance();
      final prefKey = _prefKey;
      await prefs.setString('${prefKey}_filter', DocumentFilterMode.original.name);
      await prefs.setInt('${prefKey}_rotation', 0);

      if (mounted) {
        setState(() {
          if (_showingBackSide) {
            _currentBackImageUrl = dataUrl;
          } else {
            _currentImageUrl = dataUrl;
          }
          _filterMode = DocumentFilterMode.original;
          _quarterTurns = 0;
          _inlineStatusMessage = 'Edited image permanently baked & saved!';
          _inlineStatusIsError = false;
        });
      }
      widget.onDocumentUpdated?.call();
    } catch (e) {
      if (mounted) {
        setState(() {
          _inlineStatusMessage = 'Could not bake image: ${e.toString().replaceFirst('Exception: ', '')}';
          _inlineStatusIsError = true;
        });
      }
    } finally {
      if (mounted) setState(() => _isUploadingNewImage = false);
    }
  }

  Widget _buildFilterChip({
    required String label,
    required IconData icon,
    required DocumentFilterMode mode,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isSelected = _filterMode == mode;

    return ChoiceChip(
      avatar: Icon(
        icon,
        size: 16,
        color: isSelected
            ? Colors.white
            : (isDark ? Colors.white70 : Colors.grey.shade700),
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected
              ? Colors.white
              : (isDark ? Colors.white : const Color(0xFF1E293B)),
        ),
      ),
      selected: isSelected,
      selectedColor: const Color(0xFF2563EB),
      backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
      side: BorderSide(
        color: isSelected
            ? const Color(0xFF2563EB)
            : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
      ),
      onSelected: (sel) {
        if (sel) {
          setState(() => _filterMode = mode);
          _persistPreferences(filterMode: mode);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeUrl = _showingBackSide && _currentBackImageUrl != null
        ? _currentBackImageUrl!
        : _currentImageUrl;

    final dateStr = DateFormat('dd/MM/yyyy').format(DateTime.now());

    final screenSize = MediaQuery.sizeOf(context);
    final isMobileViewport = screenSize.width < 600;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isMobileViewport ? 0 : 20),
      ),
      insetPadding: isMobileViewport
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: SafeArea(
        top: isMobileViewport,
        bottom: isMobileViewport,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobileViewport ? screenSize.width : 880,
            maxHeight: isMobileViewport ? screenSize.height : 900,
          ),
          child: Column(
            children: [
            // Studio Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: isMobileViewport ? 12 : 20, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.vertical(top: Radius.circular(isMobileViewport ? 0 : 20)),
                border: Border(bottom: BorderSide(color: isDark ? const Color(0xFF334155) : Colors.grey.shade200)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.document_scanner_rounded, color: Color(0xFF2563EB), size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Admin Document Studio',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              widget.documentTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12, color: isDark ? Colors.grey.shade400 : Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),

                      // Front / Back toggle inline on wide viewports only
                      if (!isMobileViewport && _currentBackImageUrl != null && _currentBackImageUrl!.isNotEmpty) ...[
                        SegmentedButton<bool>(
                          segments: const [
                            ButtonSegment(value: false, label: Text('Front')),
                            ButtonSegment(value: true, label: Text('Back')),
                          ],
                          selected: {_showingBackSide},
                          onSelectionChanged: (set) => setState(() => _showingBackSide = set.first),
                          style: ButtonStyle(
                            visualDensity: VisualDensity.compact,
                            foregroundColor: WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.selected)) {
                                return Colors.white;
                              }
                              return isDark ? Colors.white70 : Colors.black87;
                            }),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],

                      // Tools Collapse/Expand & Fullscreen toggles
                      IconButton(
                        icon: Icon(_isToolsExpanded ? Icons.tune_rounded : Icons.build_circle_outlined, size: 20),
                        tooltip: _isToolsExpanded ? 'Hide Studio Tools' : 'Show Studio Tools',
                        onPressed: () => setState(() => _isToolsExpanded = !_isToolsExpanded),
                      ),
                      IconButton(
                        icon: Icon(_isFullscreenPreview ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded, size: 22),
                        tooltip: _isFullscreenPreview ? 'Exit Fullscreen' : 'Fullscreen Preview',
                        onPressed: () => setState(() => _isFullscreenPreview = !_isFullscreenPreview),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'Close Studio',
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  if (isMobileViewport && _currentBackImageUrl != null && _currentBackImageUrl!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: false, label: Text('Front ID')),
                          ButtonSegment(value: true, label: Text('Back ID')),
                        ],
                        selected: {_showingBackSide},
                        onSelectionChanged: (set) => setState(() => _showingBackSide = set.first),
                        style: ButtonStyle(
                          visualDensity: VisualDensity.compact,
                          foregroundColor: WidgetStateProperty.resolveWith((states) {
                            if (states.contains(WidgetState.selected)) {
                              return Colors.white;
                            }
                            return isDark ? Colors.white70 : Colors.black87;
                          }),
                        ),
                      ),
                    ),
                  ],
                  if (_currentBackImageUrl != null &&
                      _currentBackImageUrl!.isNotEmpty &&
                      _currentImageUrl.isNotEmpty &&
                      _currentBackImageUrl!.trim() == _currentImageUrl.trim()) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.amber.shade600.withValues(alpha: 0.5)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.warning_amber_rounded, size: 16, color: Colors.amber.shade700),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Back ID is identical to Front ID',
                              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                            ),
                          ),
                          TextButton(
                            onPressed: _isUploadingNewImage ? null : () => _deleteDocument(isBackSide: true, skipConfirm: true),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            ),
                            child: const Text('Remove Duplicate', style: TextStyle(fontSize: 11)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Compact Single-Row Horizontal Scrollable Studio Toolbar
            if (_isToolsExpanded && !_isFullscreenPreview && MediaQuery.viewInsetsOf(context).bottom == 0)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                color: isDark ? const Color(0xFF1E293B).withValues(alpha: 0.5) : const Color(0xFFF1F5F9),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                    // Rotate
                    OutlinedButton.icon(
                      onPressed: _rotateClockwise,
                      icon: Icon(
                        Icons.rotate_right_rounded,
                        size: 18,
                        color: isDark ? Colors.white : theme.colorScheme.primary,
                      ),
                      label: Text(
                        'Rotate (${_quarterTurns * 90}°)',
                        style: TextStyle(
                          color: isDark ? Colors.white : theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        backgroundColor: isDark ? const Color(0xFF334155).withValues(alpha: 0.5) : Colors.white,
                        side: BorderSide(
                          color: isDark ? const Color(0xFF475569) : theme.colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Filter Modes
                    _buildFilterChip(
                      label: 'Original',
                      icon: Icons.palette_outlined,
                      mode: DocumentFilterMode.original,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      label: 'B&W Crisp',
                      icon: Icons.contrast_rounded,
                      mode: DocumentFilterMode.highContrast,
                    ),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                      label: 'Grayscale',
                      icon: Icons.monochrome_photos_rounded,
                      mode: DocumentFilterMode.grayscale,
                    ),
                    const SizedBox(width: 14),

                    // Watermark Toggle
                    FilterChip(
                      avatar: Icon(
                        _showWatermark ? Icons.verified_user_rounded : Icons.security_rounded,
                        size: 16,
                        color: _showWatermark
                            ? (isDark ? const Color(0xFF6EE7B7) : Colors.green.shade800)
                            : (isDark ? Colors.white70 : Colors.grey.shade700),
                      ),
                      label: Text(
                        'Watermark Overlay',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: _showWatermark ? FontWeight.bold : FontWeight.w500,
                          color: _showWatermark
                              ? (isDark ? Colors.white : Colors.green.shade900)
                              : (isDark ? Colors.white : const Color(0xFF1E293B)),
                        ),
                      ),
                      selected: _showWatermark,
                      selectedColor: isDark ? const Color(0xFF065F46) : const Color(0xFFD1FAE5),
                      backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                      side: BorderSide(
                        color: _showWatermark
                            ? const Color(0xFF059669)
                            : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
                      ),
                      onSelected: (val) {
                        setState(() => _showWatermark = val);
                        _persistPreferences(showWatermark: val);
                      },
                    ),
                    const SizedBox(width: 8),

                    // KYC Verified Toggle
                    FilterChip(
                      avatar: Icon(
                        _kycVerified ? Icons.verified_rounded : Icons.pending_outlined,
                        size: 16,
                        color: _kycVerified
                            ? (isDark ? const Color(0xFF6EE7B7) : Colors.green.shade800)
                            : Colors.amber,
                      ),
                      label: Text(
                        _kycVerified ? 'KYC Verified' : 'Mark KYC Verified',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: _kycVerified ? FontWeight.bold : FontWeight.w500,
                          color: _kycVerified
                              ? (isDark ? Colors.white : Colors.green.shade900)
                              : (isDark ? Colors.white : const Color(0xFF1E293B)),
                        ),
                      ),
                      selected: _kycVerified,
                      selectedColor: isDark ? const Color(0xFF065F46) : const Color(0xFFD1FAE5),
                      backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                      side: BorderSide(
                        color: _kycVerified
                            ? const Color(0xFF059669)
                            : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
                      ),
                      onSelected: _toggleKycVerified,
                    ),
                    const SizedBox(width: 14),

                    // Re-Upload / Replace Document
                    FilledButton.icon(
                      onPressed: _isUploadingNewImage ? null : () => _reuploadDocument(isBackSide: _showingBackSide),
                      icon: _isUploadingNewImage
                          ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.upload_file_rounded, size: 16),
                      label: Text(_showingBackSide
                          ? (_currentBackImageUrl != null && _currentBackImageUrl!.isNotEmpty ? 'Replace Back' : 'Upload Back')
                          : (_currentImageUrl.isNotEmpty ? 'Replace Front' : 'Upload Front')),
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        backgroundColor: const Color(0xFF047857),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                    if (_showingBackSide
                        ? (_currentBackImageUrl != null && _currentBackImageUrl!.isNotEmpty)
                        : _currentImageUrl.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: _isUploadingNewImage
                            ? null
                            : () => _deleteDocument(isBackSide: _showingBackSide),
                        icon: const Icon(Icons.delete_outline_rounded, size: 16, color: Colors.redAccent),
                        label: Text(
                          _showingBackSide ? 'Delete Back' : 'Delete Front',
                          style: const TextStyle(color: Colors.redAccent, fontSize: 12),
                        ),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.5)),
                        ),
                      ),
                    ],
                    if (activeUrl.trim().isNotEmpty && !DocumentPickerService.isPdf(activeUrl)) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: _isUploadingNewImage ? null : _bakeAndSaveImage,
                        icon: const Icon(Icons.photo_filter_rounded, size: 16, color: Color(0xFF2563EB)),
                        label: const Text(
                          'Bake & Save Image',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF2563EB)),
                        ),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          side: const BorderSide(color: Color(0xFF93C5FD)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            if (_inlineStatusMessage != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                color: _inlineStatusIsError
                    ? Colors.red.withValues(alpha: 0.14)
                    : Colors.green.withValues(alpha: 0.14),
                child: Row(
                  children: [
                    Icon(
                      _inlineStatusIsError ? Icons.error_outline_rounded : Icons.check_circle_rounded,
                      size: 16,
                      color: _inlineStatusIsError ? Colors.red.shade700 : Colors.green.shade700,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _inlineStatusMessage!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _inlineStatusIsError ? Colors.red.shade800 : Colors.green.shade800,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => setState(() => _inlineStatusMessage = null),
                      child: const Icon(Icons.close_rounded, size: 16),
                    ),
                  ],
                ),
              ),

            if (_currentBackImageUrl != null &&
                _currentBackImageUrl!.isNotEmpty &&
                _currentImageUrl.isNotEmpty &&
                _currentBackImageUrl == _currentImageUrl)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                color: Colors.amber.withValues(alpha: 0.16),
                child: Row(
                  children: [
                    const Icon(Icons.content_copy_rounded, size: 16, color: Colors.amber),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Front & Back contain the exact same file. Remove duplicate Back copy to save storage.',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500),
                      ),
                    ),
                    TextButton(
                      onPressed: _isUploadingNewImage
                          ? null
                          : () => _deleteDocument(isBackSide: true, skipConfirm: true),
                      child: const Text('Remove Duplicate Back', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),

            // Document Viewport (Pan, Zoom, Rotate, Filter & Watermark)
            Expanded(
              child: Container(
                color: isDark ? Colors.black45 : Colors.grey.shade100,
                child: ClipRect(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (activeUrl.trim().isEmpty)
                        _buildFilteredImage(activeUrl)
                      else if (DocumentPickerService.isPdf(activeUrl))
                        RotatedBox(
                          quarterTurns: _quarterTurns,
                          child: _buildFilteredImage(activeUrl),
                        )
                      else
                        ZoomableDocumentViewport(
                          minScale: 0.5,
                          maxScale: 5.0,
                          boundaryMargin: const EdgeInsets.all(100),
                          child: RepaintBoundary(
                            key: _viewportBoundaryKey,
                            child: RotatedBox(
                              quarterTurns: _quarterTurns,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  _buildFilteredImage(activeUrl),
                                  if (_showWatermark)
                                    Positioned.fill(
                                      child: IgnorePointer(
                                        child: Consumer(
                                          builder: (_, cRef, _) {
                                            final libName = cRef.watch(currentLibraryProvider).value?.name.trim();
                                            final watermarkBrand = (libName != null && libName.isNotEmpty)
                                                ? libName.toUpperCase()
                                                : 'STUDY LIBRARY';
                                            return CustomPaint(
                                              painter: SecurityWatermarkPainter(
                                                text: '$watermarkBrand • ADMISSION VERIFIED • $dateStr',
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),

                      // Diagonal Security Watermark Overlay for PDFs
                      if (_showWatermark && activeUrl.trim().isNotEmpty && DocumentPickerService.isPdf(activeUrl))
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Consumer(
                              builder: (_, cRef, _) {
                                final libName = cRef.watch(currentLibraryProvider).value?.name.trim();
                                final watermarkBrand = (libName != null && libName.isNotEmpty)
                                    ? libName.toUpperCase()
                                    : 'STUDY LIBRARY';
                                return CustomPaint(
                                  painter: SecurityWatermarkPainter(
                                    text: '$watermarkBrand • ADMISSION VERIFIED • $dateStr',
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom In-Line ID Details Editor (Responsive & Collapsible for Mobile)
            if (!_isFullscreenPreview)
              Container(
              padding: EdgeInsets.fromLTRB(16, isMobileViewport ? 8 : 14, 16, isMobileViewport ? 12 : 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(isMobileViewport ? 0 : 20)),
                border: Border(top: BorderSide(color: isDark ? const Color(0xFF334155) : Colors.grey.shade200)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isMobileViewport)
                    InkWell(
                      onTap: () => setState(() => _isEditorExpanded = !_isEditorExpanded),
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Icon(
                              Icons.badge_outlined,
                              size: 16,
                              color: isDark ? Colors.white70 : Colors.grey.shade700,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${_selectedType.displayName} • ${_idNumberController.text.trim().isEmpty ? "Not entered" : _idNumberController.text.trim()}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white : const Color(0xFF1E293B),
                                ),
                              ),
                            ),
                            Text(
                              _isEditorExpanded ? 'Hide' : 'Edit ID',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            Icon(
                              _isEditorExpanded ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_up_rounded,
                              size: 18,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (!isMobileViewport || _isEditorExpanded) ...[
                    if (isMobileViewport) const SizedBox(height: 8),
                    LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 540;

                  final dropdownWidget = DropdownButtonFormField<GovIdType>(
                    initialValue: _selectedType,
                    dropdownColor: isDark ? const Color(0xFF1E293B) : Colors.white,
                    decoration: const InputDecoration(
                      labelText: 'ID Type',
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    items: GovIdType.values.map((t) => DropdownMenuItem(
                      value: t,
                      child: Text(
                        t.displayName,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    )).toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          _selectedType = v;
                          _idNumberController.text = GovIdValidator.format(v, _idNumberController.text);
                        });
                      }
                    },
                  );

                  final idFieldWidget = ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _idNumberController,
                    builder: (context, val, child) {
                      final rawText = val.text.trim();
                      final isValid = rawText.isNotEmpty &&
                          GovIdValidator.isValid(_selectedType, rawText);
                      final showWarning = rawText.isNotEmpty && !isValid;

                      return TextFormField(
                        controller: _idNumberController,
                        decoration: InputDecoration(
                          labelText: '${_selectedType.displayName} Number',
                          hintText: _selectedType.placeholder,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          border: const OutlineInputBorder(),
                          isDense: true,
                          prefixIcon: const Icon(Icons.credit_card_rounded, size: 18),
                          suffixIcon: rawText.isEmpty
                              ? null
                              : isValid
                                  ? const Tooltip(
                                      message: 'Valid Checksum / Format Verified',
                                      child: Icon(Icons.verified_rounded, color: Color(0xFF059669), size: 18),
                                    )
                                  : showWarning
                                      ? const Tooltip(
                                          message: 'Invalid format or checksum mismatch',
                                          child: Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706), size: 18),
                                        )
                                      : null,
                        ),
                        textCapitalization: GovIdValidator.textCapitalization(_selectedType),
                        keyboardType: GovIdValidator.keyboardType(_selectedType),
                        inputFormatters: GovIdValidator.inputFormatters(_selectedType),
                      );
                    },
                  );

                  final ocrButton = OutlinedButton.icon(
                    onPressed: (_isOcrScanning || activeUrl.trim().isEmpty)
                        ? null
                        : () => _runOcrScanAndFix(activeUrl),
                    icon: _isOcrScanning
                        ? const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.document_scanner_rounded, size: 17),
                    label: Text(_isOcrScanning ? 'Scanning...' : 'OCR Scan'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );

                  final saveButton = FilledButton.icon(
                    onPressed: _isSavingDetails ? null : _saveIdDetails,
                    icon: _isSavingDetails
                        ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.save_rounded, size: 18),
                    label: const Text('Save All Changes'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );

                  if (isNarrow) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 120, child: dropdownWidget),
                            const SizedBox(width: 8),
                            Expanded(child: idFieldWidget),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: ocrButton),
                            const SizedBox(width: 8),
                            Expanded(child: saveButton),
                          ],
                        ),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      SizedBox(width: 150, child: dropdownWidget),
                      const SizedBox(width: 10),
                      Expanded(child: idFieldWidget),
                      const SizedBox(width: 8),
                      ocrButton,
                      const SizedBox(width: 8),
                      saveButton,
                    ],
                  );
                },
              ),
                  ],
                ],
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  Widget _buildFilteredImage(String url) {
    if (url.trim().isEmpty) {
      return Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          margin: const EdgeInsets.all(16),
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF334155)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.cloud_upload_outlined, color: Color(0xFF60A5FA), size: 48),
              ),
              const SizedBox(height: 16),
              const Text(
                'No Document Attached Yet',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Attach a Government ID (Aadhaar, PAN, Voter ID, Driving Licence, etc.) to verify this student.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _isUploadingNewImage ? null : () => _reuploadDocument(isBackSide: _showingBackSide),
                icon: const Icon(Icons.upload_file_rounded, size: 18),
                label: Text(_showingBackSide ? 'Upload Back Side Document' : 'Upload Front Side Document'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF047857),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final Widget contentWidget = DocumentPickerService.isPdf(url)
        ? Padding(
            padding: const EdgeInsets.all(12),
            child: InAppPdfViewer(
              pdfUrlOrDataUrl: url,
              title: widget.documentTitle,
              compact: true,
            ),
          )
        : ImageService.buildImageWidget(url, fit: BoxFit.contain);

    final colorFilter = DocumentFilterUtils.colorFilterFor(_filterMode);
    if (colorFilter != null) {
      return ColorFiltered(
        colorFilter: colorFilter,
        child: contentWidget,
      );
    }

    return contentWidget;
  }
}

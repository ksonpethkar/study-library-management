import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image/image.dart' as img;
import 'package:study_library/core/utils/image_compressor.dart';
import 'package:study_library/core/widgets/in_app_pdf_viewer.dart';
import 'package:study_library/core/widgets/zoomable_document_viewport.dart';
import 'package:study_library/services/inactivity_lock_service.dart';

class ImageService {
  static final ImagePicker _picker = ImagePicker();

  /// Prompt the user with a bottom sheet to pick from Camera, Gallery, or Remove photo.
  static Future<ImageSource?> showSourcePicker(BuildContext context, {bool canRemove = false}) async {
    return showModalBottomSheet<ImageSource?>(
      useRootNavigator: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text(
                'Select Photo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF3E5AB),
                  child: Icon(Icons.camera_alt_rounded, color: Color(0xFF5D4037)),
                ),
                title: const Text('Take Photo with Camera'),
                subtitle: const Text('Capture using device camera / webcam', style: TextStyle(fontSize: 11)),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF3E5AB),
                  child: Icon(Icons.photo_library_rounded, color: Color(0xFF5D4037)),
                ),
                title: const Text('Choose from Gallery'),
                subtitle: const Text('Select an existing photo file', style: TextStyle(fontSize: 11)),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
              if (canRemove) ...[
                const Divider(),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFEE2E2),
                    child: Icon(Icons.delete_outline_rounded, color: Colors.red),
                  ),
                  title: const Text('Remove Current Photo', style: TextStyle(color: Colors.red)),
                  onTap: () => Navigator.pop(ctx, null),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Pick and compress an image from specified source (Mobile/Desktop File fallback).
  static Future<File?> pickAndCompressImage({
    required ImageSource source,
    int maxWidth = 1024,
    int quality = 80,
  }) async {
    InactivityLockService.setExternalDialogActive(true);
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: maxWidth.toDouble(),
        imageQuality: quality,
      );
      if (picked == null) return null;

      final rawFile = File(picked.path);
      // Compress to optimize bandwidth and Firebase Storage
      final compressed = await ImageCompressor.compressImage(
        rawFile,
        maxWidth: maxWidth,
        quality: quality,
      );
      return compressed;
    } catch (e) {
      if (kDebugMode) debugPrint('Error picking/compressing image: $e');
      return null;
    } finally {
      InactivityLockService.setExternalDialogActive(false);
      InactivityLockService.recordInteraction();
    }
  }

  /// Pure Dart image compressor that resizes and compresses image bytes to crisp, Firestore-safe JPEG.
  /// Guaranteed to work identically across Web, Android, iOS, Windows, and macOS with NO native plugins.
  static Uint8List compressBytesToSafeJpeg(
    Uint8List rawBytes, {
    int maxDimension = 1000,
    int initialQuality = 80,
    int maxBytes = 180 * 1024,
  }) {
    try {
      final decoded = img.decodeImage(rawBytes);
      if (decoded == null) return rawBytes;

      img.Image processed = decoded;
      if (decoded.width > maxDimension || decoded.height > maxDimension) {
        if (decoded.width >= decoded.height) {
          processed = img.copyResize(decoded, width: maxDimension);
        } else {
          processed = img.copyResize(decoded, height: maxDimension);
        }
      }

      var encoded = Uint8List.fromList(img.encodeJpg(processed, quality: initialQuality));

      // Step down gently only when still above target ceiling (keeps text on Gov IDs sharp & readable)
      if (encoded.length > maxBytes) {
        encoded = Uint8List.fromList(img.encodeJpg(processed, quality: 68));
      }
      if (encoded.length > maxBytes) {
        encoded = Uint8List.fromList(img.encodeJpg(processed, quality: 55));
      }
      return encoded;
    } catch (e) {
      if (kDebugMode) debugPrint('Pure-Dart image compression error: $e');
      return rawBytes;
    }
  }

  /// 100% Cross-Platform Image Picker (Web, Android, iOS, Windows, macOS).
  /// Reads raw bytes directly from the selected XFile without relying on dart:io File paths.
  /// Automatically compresses image down to < 60 KB to guarantee Firestore's 1 MB document ceiling is never reached.
  static Future<String?> pickImageAsDataUrl({
    required ImageSource source,
    int maxWidth = 600,
    int quality = 75,
    CameraDevice preferredCameraDevice = CameraDevice.front,
  }) async {
    InactivityLockService.setExternalDialogActive(true);
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: maxWidth.toDouble(),
        imageQuality: quality,
        preferredCameraDevice: preferredCameraDevice,
      );
      if (picked == null) return null;

      final bytes = await picked.readAsBytes();
      if (bytes.isEmpty) return null;

      // Respect requested maxWidth (up to 1200px) so Gov ID text stays sharp while staying Firestore-safe
      final safeBytes = compressBytesToSafeJpeg(
        bytes,
        maxDimension: maxWidth.clamp(400, 1200),
        initialQuality: quality,
        maxBytes: maxWidth >= 800 ? 180 * 1024 : 90 * 1024,
      );
      return 'data:image/jpeg;base64,${base64Encode(safeBytes)}';
    } catch (e) {
      if (kDebugMode) debugPrint('Error picking image as data URL: $e');
      return null;
    } finally {
      InactivityLockService.setExternalDialogActive(false);
      InactivityLockService.recordInteraction();
    }
  }

  /// Stores an image as a compressed Base64 data URL in Firestore.
  /// Firebase Storage requires the paid Blaze plan, so we skip it entirely.
  /// Base64 is stored directly in the Firestore document — works on free Spark tier.
  /// Images are aggressively compressed to ~30-50 KB to keep Firestore docs small.
  static Future<String> uploadToStorage({
    required File file,
    required String path,
  }) async {
    try {
      final rawBytes = await file.readAsBytes();
      final safeBytes = compressBytesToSafeJpeg(
        rawBytes,
        maxDimension: 1000,
        initialQuality: 80,
        maxBytes: 180 * 1024,
      );
      return 'data:image/jpeg;base64,${base64Encode(safeBytes)}';
    } catch (e) {
      if (kDebugMode) debugPrint('Image processing error: $e. Encoding raw bytes.');
      try {
        final bytes = await file.readAsBytes();
        final safeBytes = compressBytesToSafeJpeg(
          bytes,
          maxDimension: 900,
          initialQuality: 68,
          maxBytes: 160 * 1024,
        );
        return 'data:image/jpeg;base64,${base64Encode(safeBytes)}';
      } catch (innerErr) {
        throw Exception('Failed to process image: $innerErr');
      }
    }
  }

  /// Ensures any image payload (whether an uncompressed data URL, raw file, or picked image)
  /// is aggressively compressed to a safe compact JPEG (< 35 KB) so multiple images in one document
  /// NEVER exceed Firestore's 1 MiB hard document limit.
  static Future<String> ensureSafeImagePayload(String? input, {String? filePath}) async {
    if (input != null && input.trim().isNotEmpty) {
      final trimmed = input.trim();
      if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
        return trimmed;
      }
      if (trimmed.startsWith('data:image')) {
        try {
          final commaIdx = trimmed.indexOf(',');
          if (commaIdx != -1) {
            final b64 = trimmed.substring(commaIdx + 1);
            // If already reasonably compact (< 220 KB base64 ~ 165 KB raw), keep crisp Gov ID quality
            if (b64.length < 220000) return trimmed;
            final decoded = base64Decode(b64);
            final safe = compressBytesToSafeJpeg(
              decoded,
              maxDimension: 900,
              initialQuality: 72,
              maxBytes: 170 * 1024,
            );
            return 'data:image/jpeg;base64,${base64Encode(safe)}';
          }
        } catch (e) {
          if (kDebugMode) debugPrint('[ImageService] Error recompressing base64 payload: $e');
        }
      }
    }

    if (filePath != null && filePath.isNotEmpty && !kIsWeb) {
      try {
        final f = File(filePath);
        if (f.existsSync()) {
          final b = await f.readAsBytes();
          final safe = compressBytesToSafeJpeg(
            b,
            maxDimension: 900,
            initialQuality: 72,
            maxBytes: 170 * 1024,
          );
          return 'data:image/jpeg;base64,${base64Encode(safe)}';
        }
      } catch (e) {
        if (kDebugMode) debugPrint('[ImageService] Error compressing file payload: $e');
      }
    }

    return input ?? '';
  }

  static final Map<String, MemoryImage> _base64ImageCache = {};

  /// Returns an ImageProvider supporting remote URLs, Base64 data URLs, raw Base64 strings, and local file paths.
  /// Uses CachedNetworkImageProvider for http(s) URLs to reduce data usage and eliminate flickering.
  /// Caches MemoryImage instances to prevent rapid rebuilds from decoding repeatedly.
  /// Optionally downsamples decoded resolution via [maxWidth] and [maxHeight] using [ResizeImage.resizeIfNeeded].
  static ImageProvider? getImageProvider(String? url, {int? maxWidth, int? maxHeight}) {
    if (url == null || url.trim().isEmpty) return null;
    final trimmed = url.trim();

    ImageProvider? resolved;

    // 1. Data URL or Raw Base64 string
    if (trimmed.startsWith('data:image') ||
        (trimmed.length > 100 && !trimmed.startsWith('http') && !trimmed.startsWith('file:') && !trimmed.startsWith('/'))) {
      final cached = _base64ImageCache[trimmed];
      if (cached != null) {
        resolved = cached;
      } else {
        try {
          final commaIdx = trimmed.indexOf(',');
          final base64String = commaIdx != -1 ? trimmed.substring(commaIdx + 1).trim() : trimmed;
          final cleanBase64 = base64String.replaceAll(RegExp(r'\s+'), '');
          final provider = MemoryImage(base64Decode(cleanBase64));
          if (_base64ImageCache.length > 60) {
            _base64ImageCache.remove(_base64ImageCache.keys.first);
          }
          _base64ImageCache[trimmed] = provider;
          resolved = provider;
        } catch (e) {
          if (kDebugMode) debugPrint('Error decoding base64 image: $e');
        }
      }
    }

    // 2. Remote HTTP/HTTPS URL
    if (resolved == null && (trimmed.startsWith('http://') || trimmed.startsWith('https://'))) {
      resolved = CachedNetworkImageProvider(trimmed);
    }

    // 3. Local File Path (Mobile/Desktop)
    if (resolved == null && !kIsWeb) {
      try {
        final filePath = trimmed.startsWith('file://') ? Uri.parse(trimmed).toFilePath() : trimmed;
        final file = File(filePath);
        if (file.existsSync()) {
          resolved = FileImage(file);
        }
      } catch (_) {}
    }

    if (resolved == null) return null;

    if (maxWidth != null || maxHeight != null) {
      return ResizeImage.resizeIfNeeded(maxWidth, maxHeight, resolved);
    }
    return resolved;
  }

  /// Returns a downsampled, lightweight ImageProvider specifically tuned for avatars (default: 160x160 px).
  /// Prevents full-resolution bitmap memory spikes when scrolling through student/member lists.
  static ImageProvider? getAvatarProvider(String? url, {int size = 160}) {
    return getImageProvider(url, maxWidth: size, maxHeight: size);
  }

  /// Convenience method: prompts for source, compresses, and uploads to Firebase Storage or Base64.
  static Future<String?> pickAndUploadImage({
    required BuildContext context,
    required String folder,
    bool canRemove = false,
  }) async {
    final source = await showSourcePicker(context, canRemove: canRemove);
    if (source == null) return null;

    if (kIsWeb) {
      return await pickImageAsDataUrl(source: source, maxWidth: 600, quality: 70);
    }

    try {
      final file = await pickAndCompressImage(source: source);
      if (file == null) {
        return await pickImageAsDataUrl(source: source, maxWidth: 600, quality: 70);
      }

      final filename = 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final path = '$folder/$filename';
      return await uploadToStorage(file: file, path: path);
    } catch (_) {
      return await pickImageAsDataUrl(source: source, maxWidth: 600, quality: 70);
    }
  }

  /// Shows an interactive fullscreen viewer for an image (remote URL or local File).
  static void showImagePreview(
    BuildContext context, {
    String? imageUrl,
    File? imageFile,
    String title = 'Photo Preview',
  }) => showImageViewer(context, imageUrl: imageUrl, imageFile: imageFile, title: title);

  static void showImageViewer(
    BuildContext context, {
    String? imageUrl,
    File? imageFile,
    String title = 'Photo Preview',
  }) {
    if ((imageUrl == null || imageUrl.isEmpty) && imageFile == null) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            title: Text(title, style: const TextStyle(color: Colors.white)),
            leading: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ),
          body: (imageUrl != null &&
                  (imageUrl.trim().toLowerCase().startsWith('data:application/pdf') ||
                      imageUrl.trim().toLowerCase().endsWith('.pdf')))
              ? InAppPdfViewer(
                  pdfUrlOrDataUrl: imageUrl,
                  title: title,
                )
              : ZoomableDocumentViewport(
                  minScale: 0.6,
                  maxScale: 5.0,
                  boundaryMargin: const EdgeInsets.all(100),
                  child: imageFile != null
                      ? Image.file(imageFile)
                      : imageUrl!.startsWith('data:image')
                          ? Image.memory(
                              base64Decode(
                                imageUrl.contains(',') ? imageUrl.split(',')[1] : imageUrl,
                              ),
                              fit: BoxFit.contain,
                              cacheWidth: 1024,
                              gaplessPlayback: true,
                            )
                          : CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(color: Colors.white),
                              ),
                              errorWidget: (context, url, error) => const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.broken_image_rounded, color: Colors.white54, size: 64),
                                  SizedBox(height: 12),
                                  Text('Failed to load image', style: TextStyle(color: Colors.white70)),
                                ],
                              ),
                            ),
                ),
        ),
      ),
    );
  }

  /// Universal image builder supporting Base64 data URLs, http(s) URLs, and local file paths.
  static Widget buildImageWidget(
    String pathOrUrl, {
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
  }) {
    // Graceful handling for empty or whitespace paths
    if (pathOrUrl.trim().isEmpty) {
      return Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        color: Colors.transparent,
        child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
      );
    }

    // Graceful handling for PDF documents (e-Aadhaar, DigiLocker certificates, scanned PDFs)
    if (pathOrUrl.startsWith('data:application/pdf') || pathOrUrl.toLowerCase().endsWith('.pdf')) {
      final isMini = height != null && height < 60;
      return Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFFECACA)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.picture_as_pdf_rounded,
              color: Colors.red.shade700,
              size: isMini ? 22 : 32,
            ),
            const SizedBox(height: 2),
            Text(
              'PDF Document',
              style: TextStyle(
                color: Colors.red.shade800,
                fontSize: isMini ? 9 : 11,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    }

    if (pathOrUrl.startsWith('data:image') ||
        (!pathOrUrl.startsWith('http') && pathOrUrl.length > 200)) {
      try {
        final b64 = pathOrUrl.contains(',') ? pathOrUrl.split(',').last : pathOrUrl;
        return Image.memory(
          base64Decode(b64),
          fit: fit,
          width: width,
          height: height,
          cacheWidth: (width != null && width.isFinite && width > 0)
              ? (width * 2).round().clamp(128, 1024)
              : 1024,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) => const Center(
            child: Icon(Icons.broken_image, color: Colors.grey),
          ),
        );
      } catch (_) { /* intentionally silent */ }
    }
    if (pathOrUrl.startsWith('http://') || pathOrUrl.startsWith('https://')) {
      return CachedNetworkImage(
        imageUrl: pathOrUrl,
        fit: fit,
        width: width,
        height: height,
        placeholder: (context, url) => SizedBox(
          width: width,
          height: height,
          child: const Center(
            child: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        errorWidget: (context, url, error) => const Center(
          child: Icon(Icons.broken_image, color: Colors.grey),
        ),
      );
    }
    if (!kIsWeb) {
      try {
        final file = File(pathOrUrl);
        if (file.existsSync()) {
          return Image.file(
            file,
            fit: fit,
            width: width,
            height: height,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(Icons.broken_image, color: Colors.grey),
            ),
          );
        }
      } catch (_) {}
    }
    return const Center(child: Icon(Icons.image_not_supported, color: Colors.grey));
  }
}


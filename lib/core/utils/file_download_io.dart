import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> downloadFilePlatform({
  required String fileName,
  required List<int> bytes,
  required String mimeType,
  bool showShareSheet = false,
}) async {
  File? targetFile;

  // On Android, attempt writing directly to the public Download directory
  if (Platform.isAndroid) {
    try {
      final publicDownloads = Directory('/storage/emulated/0/Download');
      if (await publicDownloads.exists()) {
        final f = File('${publicDownloads.path}/$fileName');
        await f.writeAsBytes(bytes, flush: true);
        targetFile = f;
      }
    } catch (e) {
      debugPrint('[FileDownload] Public Download folder write error: $e');
    }

    if (targetFile == null) {
      try {
        final d = await getDownloadsDirectory();
        if (d != null) {
          final f = File('${d.path}/$fileName');
          await f.writeAsBytes(bytes, flush: true);
          targetFile = f;
        }
      } catch (e) {
        debugPrint('[FileDownload] getDownloadsDirectory write error: $e');
      }
    }
  }

  // Fallback to application documents directory (works reliably on iOS/Android/Desktop)
  if (targetFile == null) {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    targetFile = file;
  }

  // On Android/iOS, always open the OS share/save sheet so users can Save to
  // Downloads / Drive or open in a PDF viewer (Scoped Storage blocks direct
  // writes to /storage/emulated/0/Download on Android 11–15+).
  final shouldShare = showShareSheet || Platform.isAndroid || Platform.isIOS;
  if (shouldShare) {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(targetFile.path, name: fileName, mimeType: mimeType)],
        subject: fileName,
      ),
    );
  }
}

import 'file_download_stub.dart'
    if (dart.library.js_interop) 'file_download_web.dart'
    if (dart.library.io) 'file_download_io.dart';

class FileDownloadHelper {
  FileDownloadHelper._();

  static Future<void> downloadFile({
    required String fileName,
    required List<int> bytes,
    required String mimeType,
    bool showShareSheet = false,
  }) async {
    return downloadFilePlatform(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
      showShareSheet: showShareSheet,
    );
  }
}

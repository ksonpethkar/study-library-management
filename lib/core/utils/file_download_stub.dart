Future<void> downloadFilePlatform({
  required String fileName,
  required List<int> bytes,
  required String mimeType,
  bool showShareSheet = false,
}) async {
  throw UnsupportedError('File download is not supported on this platform.');
}

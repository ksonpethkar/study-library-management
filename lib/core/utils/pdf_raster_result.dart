import 'dart:typed_data';

/// Result of attempting to unlock/rasterize a PDF page into a compressed JPEG.
class PdfRasterResult {
  final Uint8List? jpegBytes;
  final bool passwordRequired;
  final bool incorrectPassword;
  final String? errorMessage;

  const PdfRasterResult({
    this.jpegBytes,
    this.passwordRequired = false,
    this.incorrectPassword = false,
    this.errorMessage,
  });
}

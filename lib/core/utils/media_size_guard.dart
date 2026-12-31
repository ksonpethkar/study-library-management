/// Guardrail helper for Firestore document size & Android memory hygiene.
///
/// Storing multi-megabyte base64 data URIs directly inside frequently-read
/// Firestore list documents (`students`, `receipts`, `requests`) inflates
/// read bandwidth and triggers Android `OutOfMemoryError` crashes inside
/// Firestore's Java Protobuf decoder.
class MediaSizeGuard {
  /// Safe maximum inline base64 length (~250 KB) for Firestore documents.
  static const int maxInlineBase64Chars = 250 * 1024;

  /// Returns true if [value] is an inline base64 data URI exceeding the safe cap.
  static bool isOversizedDataUri(String? value, {int maxChars = maxInlineBase64Chars}) {
    if (value == null || value.isEmpty) return false;
    return value.startsWith('data:') && value.length > maxChars;
  }

  /// Returns a safe value for Firestore storage: keeps HTTPS URLs and small
  /// data URIs untouched, and returns `null` when an oversized base64 URI
  /// would bloat list documents or risk OOM crashes.
  static String? sanitizeForFirestore(String? value, {int maxChars = maxInlineBase64Chars}) {
    if (value == null || value.isEmpty) return value;
    if (isOversizedDataUri(value, maxChars: maxChars)) return null;
    return value;
  }

  /// Estimates decoded byte size of a base64 data URI.
  static int estimateDecodedBytes(String dataUri) {
    final commaIdx = dataUri.indexOf(',');
    if (commaIdx < 0) return 0;
    final b64Len = dataUri.length - commaIdx - 1;
    return (b64Len * 3) ~/ 4;
  }
}

import 'dart:js_interop';
import 'package:web/web.dart' as web;

/// Immediately stops every active MediaStreamTrack attached to any `<video>`
/// element so laptop/browser webcam LEDs turn off instantaneously when a
/// scanner screen is closed, popped, backgrounded, or disposed.
void releaseWebCameraTracks() {
  try {
    final videos = web.document.querySelectorAll('video');
    for (var i = 0; i < videos.length; i++) {
      final node = videos.item(i);
      if (node == null) continue;
      final video = node as web.HTMLVideoElement;
      final src = video.srcObject;
      if (src != null) {
        final stream = src as web.MediaStream;
        final tracks = stream.getTracks().toDart;
        for (final track in tracks) {
          try {
            track.stop();
          } catch (_) {}
        }
        try {
          video.pause();
        } catch (_) {}
        video.srcObject = null;
      }
    }
  } catch (_) {}
}

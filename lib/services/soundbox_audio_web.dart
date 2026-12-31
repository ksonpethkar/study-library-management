import 'dart:js_interop';
import 'package:web/web.dart' as web;

/// Web implementation of soundbox audio chime and speech synthesis.
/// Uses typed Web Audio API (AudioContext) and Web Speech API (SpeechSynthesis)
/// via `package:web` + `dart:js_interop` (Wasm & modern JS-interop ready).

web.AudioContext? _soundboxAudioCtx;

@JS('_activeSoundboxUtterance')
external set _jsActiveSoundboxUtterance(web.SpeechSynthesisUtterance? value);

void _playAscendingChimeNotes(web.AudioContext ctx) {
  const freqs = [523.25, 659.25, 783.99, 1046.50];
  const step = 0.075;
  final now = ctx.currentTime;
  for (var i = 0; i < freqs.length; i++) {
    final st = now + (i * step);
    final et = st + 0.16;
    final osc = ctx.createOscillator();
    final gain = ctx.createGain();
    osc.type = 'sine';
    osc.frequency.setValueAtTime(freqs[i], st);
    gain.gain.setValueAtTime(0.01, st);
    gain.gain.linearRampToValueAtTime(0.35, st + 0.015);
    gain.gain.exponentialRampToValueAtTime(0.001, et);
    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(st);
    osc.stop(et);
  }
}

void playWebSoundboxChime() {
  try {
    final ctx = _soundboxAudioCtx ??= web.AudioContext();
    if (ctx.state == 'suspended') {
      ctx.resume().toDart.then((_) {
        _playAscendingChimeNotes(ctx);
      }).catchError((_) {});
    } else {
      _playAscendingChimeNotes(ctx);
    }
  } catch (_) {
    // Graceful fallback
  }
}

web.SpeechSynthesisVoice? _pickSoftFemaleVoice(
  web.SpeechSynthesis synth,
  String targetLang,
) {
  try {
    final voices = synth.getVoices().toDart;
    if (voices.isEmpty) return null;
    final langPrefix = targetLang.split('-').first.toLowerCase();
    final preferredKeywords = <String>[
      'aarohi',
      'swara',
      'neerja',
      'ananya',
      'kavya',
      'lekha',
      'heera',
      'kalpana',
      'natural',
      'neural',
      'female',
      'google हिन्दी',
      'google मराठी',
      'google uk english female',
    ];

    web.SpeechSynthesisVoice? bestLangVoice;
    int bestScore = -1;

    for (final v in voices) {
      final vLang = v.lang.toLowerCase();
      final vName = v.name.toLowerCase();
      final exactLang = vLang == targetLang.toLowerCase();
      final samePrefix = vLang.startsWith(langPrefix);
      if (!exactLang && !samePrefix) continue;

      int score = exactLang ? 40 : 20;
      if (vName.contains('online') || vName.contains('natural') || vName.contains('neural')) {
        score += 35;
      }
      for (final kw in preferredKeywords) {
        if (vName.contains(kw)) {
          score += 25;
          break;
        }
      }
      if (vName.contains('male') && !vName.contains('female')) {
        score -= 40;
      }

      if (score > bestScore) {
        bestScore = score;
        bestLangVoice = v;
      }
    }
    return bestLangVoice;
  } catch (_) {
    return null;
  }
}

void speakWebAnnouncement(String text, String languageCode) {
  try {
    final synth = web.window.speechSynthesis;
    if (synth.speaking) {
      synth.cancel();
    }
    if (synth.paused) {
      synth.resume();
    }

    final utterance = web.SpeechSynthesisUtterance(text);

    final targetLang = languageCode == 'hi'
        ? 'hi-IN'
        : (languageCode == 'mr' ? 'mr-IN' : 'en-IN');
    utterance.lang = targetLang;

    final preferredVoice = _pickSoftFemaleVoice(synth, targetLang);
    if (preferredVoice != null) {
      utterance.voice = preferredVoice;
    }

    // Gentle, soft pacing and warm pitch for reception speakers
    utterance.rate = 0.90;
    utterance.pitch = 1.08;
    utterance.volume = 0.95;

    // Retain global reference on window to prevent premature Chrome garbage collection
    _jsActiveSoundboxUtterance = utterance;
    utterance.onend = ((web.Event _) {
      _jsActiveSoundboxUtterance = null;
    }).toJS;
    utterance.onerror = ((web.Event _) {
      _jsActiveSoundboxUtterance = null;
    }).toJS;

    // Small delay ensures previous cancel event does not clobber speech
    Future.delayed(const Duration(milliseconds: 60), () {
      try {
        if (synth.paused) synth.resume();
        synth.speak(utterance);
      } catch (_) {}
    });
  } catch (_) {
    // Graceful fallback
  }
}

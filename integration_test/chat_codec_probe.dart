import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

// FFmpeg smptebars, 96x96. avifenc, cwebp and cjpeg at quality 75.
// Debug-only fixtures. Never negotiate formats for actual chat attachments.
const _images = {
  'avif': 'AAAAIGZ0eXBhdmlmAAAAAGF2aWZtaWYxbWlhZk1BMUEAAADrbWV0YQAAAAAAAAAhaGRscgAAAAAAAAAAcGljdAAAAAAAAAAAAAAAAAAAAAAOcGl0bQAAAAAAAQAAAB5pbG9jAAAAAEQAAAEAAQAAAAEAAAETAAAA0QAAAChpaW5mAAAAAAABAAAAGmluZmUCAAAAAAEAAGF2MDFDb2xvcgAAAABqaXBycAAAAEtpcGNvAAAAFGlzcGUAAAAAAAAAYAAAAGAAAAAQcGl4aQAAAAADCAgIAAAADGF2MUOBIAAAAAAAE2NvbHJuY2x4AAEADQAGgAAAABdpcG1hAAAAAAAAAAEAAQQBAoMEAAAA2W1kYXQSAAoJOBmv32kBDQaQMsEBREwmMkgQQQTygAKgQNvTyQZcHMnCnnh2zX/W2/A5Ud9y9unkzjkCnRHVu9qPq+0RoeS4mNNw31QD+2A0JK/SOdnTT3GDVryJ8BaysxSI+RR3iLrtMdMNlFNcBGLN8tc1t0dKaNC3i8vWNo6sizLCn6D9qJeGbOgIY5BiLFm6qEUkSAzni8OwOHFSYRdcy7Fv9ANCZ71+Ei7zvoYVVOR2BDEVATg2T05PUf4o2Pf2XYTkyaXY57/rl7/xlzeDPc5ToA==',
  'webp': 'UklGRr4BAABXRUJQVlA4ILIBAACQEQCdASpgAGAAPnkylEekoyIhOrd8AJAPCWgAyu5VfgH4k9715rnX46/k7yZZQD8i/ov2zdoD//+n/6f9te/wH+q/oHAAfzfrAP0r9f/q/8tE/o3uIzwA1QBZItwyEIhy3NjuiG8cutTBQiP2c3+RH7KasPjs8KhqIgLzNJMkdZlV3xxAil0eD22Y2d4pcwi7aw3/mAD84tfNoGZbP61X3SNCYE6uvZf/v/2AUPPCYOOvhMHO/LH+082s3iTCkJBCPaL4CbrLUl2GT4cd3Fv+/aPwlW/iJ99Bh/RrXsLWchzL3Gy/IX4e9HWQvDWo/Xf4B/7c9jWl8Jj1mePhMfOyGtLc5NcpLH7sp4lFXIrKL1G7QARzWNRHHyuoz2GASQATSMGH9HGLojhchAZe12zAFHcL5XvJByEQPVamE//WGL6NSvmJ1O/+ERn9XfRqy/g30GnqqVI/ToOLGEtsv2jVvmqY9pVvf5KwDURydz5Zv/NLCdAxWpZesOa1k2q2AA7/yLj+LSfH7xw3KPo0aSSN/9Q2XKVBE8SnhULTClaMRpN/iHGFm9Fe1IJf/LFWAAAAAA==',
  'jpg': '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',
};

Future<bool> _decode(Uint8List bytes) async {
  ui.Codec? codec;
  try {
    codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final image = frame.image;
    try {
      return image.width == 96 && image.height == 96;
    } finally {
      image.dispose();
    }
  } on Exception {
    return false;
  } finally {
    codec?.dispose();
  }
}

Future<Map<String, int>> checkCodecs() async {
  final times = <String, int>{};
  final bytes = _images.map((key, value) => MapEntry(key, base64Decode(value)));
  for (final entry in bytes.entries) {
    final timer = Stopwatch()..start();
    final ok = await _decode(entry.value);
    times[entry.key] = ok ? timer.elapsedMicroseconds : -1;
    if (!ok && entry.key != 'avif') throw StateError('Required codec failed');
  }
  for (final target in ['webp', 'jpg']) {
    String? selected;
    for (final entry in bytes.entries) {
      final image = entry.key == target
          ? entry.value
          : entry.value.sublist(0, 4);
      if (await _decode(image)) {
        selected = entry.key;
        break;
      }
    }
    if (selected != target) throw StateError('Decode fallback failed');
  }
  return times;
}

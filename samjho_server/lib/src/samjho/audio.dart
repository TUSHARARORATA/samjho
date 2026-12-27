import 'dart:math';
import 'dart:typed_data';

/// Audio arrives as 16 kHz, mono, 16-bit little-endian PCM.
const sampleRate = 16000;
const bytesPerSecond = sampleRate * 2;

/// Root-mean-square loudness of PCM16 samples, 0..1.
double rms(Uint8List pcm, [int start = 0, int? end]) {
  end ??= pcm.length;
  final data = ByteData.sublistView(pcm);
  var sum = 0.0;
  var n = 0;
  for (var i = start; i + 1 < end; i += 2) {
    final s = data.getInt16(i, Endian.little) / 32768.0;
    sum += s * s;
    n++;
  }
  return n == 0 ? 0 : sqrt(sum / n);
}

/// Wraps PCM16 mono samples in a WAV header so the AI can read them.
Uint8List wavFromPcm(Uint8List pcm) {
  final header = ByteData(44);
  void ascii(int offset, String s) {
    for (var i = 0; i < s.length; i++) {
      header.setUint8(offset + i, s.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  header.setUint32(4, 36 + pcm.length, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  header.setUint32(16, 16, Endian.little);
  header.setUint16(20, 1, Endian.little); // PCM
  header.setUint16(22, 1, Endian.little); // mono
  header.setUint32(24, sampleRate, Endian.little);
  header.setUint32(28, bytesPerSecond, Endian.little);
  header.setUint16(32, 2, Endian.little);
  header.setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  header.setUint32(40, pcm.length, Endian.little);
  return Uint8List.fromList([...header.buffer.asUint8List(), ...pcm]);
}

/// Cuts a live audio stream into sentence-sized chunks.
///
/// A chunk ends at a pause (300 ms of quiet after at least [minSeconds]) or
/// when it reaches [maxSeconds]. Chunks that are almost all silence are
/// dropped, so a quiet room costs no AI calls.
class Chunker {
  Chunker({
    this.minSeconds = 2.5,
    this.maxSeconds = 7,
    this.silenceLevel = 0.012,
  });

  final double minSeconds;
  final double maxSeconds;
  final double silenceLevel;
  final BytesBuilder _buf = BytesBuilder(copy: false);

  // 500 ms: long enough that a comma inside a sentence does not split it.
  static const _pauseBytes = bytesPerSecond ~/ 2;

  /// Adds samples and returns any finished chunks.
  List<Uint8List> add(Uint8List pcm) {
    _buf.add(pcm);
    final out = <Uint8List>[];
    while (true) {
      final len = _buf.length;
      final seconds = len / bytesPerSecond;
      if (seconds < minSeconds) break;
      final bytes = _buf.toBytes();
      final tailQuiet = rms(bytes, len - _pauseBytes, len) < silenceLevel;
      if (!(tailQuiet || seconds >= maxSeconds)) break;
      final cut = seconds >= maxSeconds && !tailQuiet
          ? (maxSeconds * bytesPerSecond).toInt() & ~1
          : len;
      final chunk = Uint8List.sublistView(bytes, 0, cut);
      final rest = Uint8List.sublistView(bytes, cut);
      _buf.clear();
      _buf.add(Uint8List.fromList(rest));
      if (_hasSpeech(chunk)) out.add(Uint8List.fromList(chunk));
      if (rest.isEmpty) break;
    }
    return out;
  }

  /// Whatever is left when the teacher stops speaking.
  Uint8List? flush() {
    final bytes = _buf.takeBytes();
    if (bytes.length < bytesPerSecond ~/ 2 || !_hasSpeech(bytes)) return null;
    return bytes;
  }

  /// True if at least ~0.4 s of the chunk is louder than the silence level.
  bool _hasSpeech(Uint8List pcm) {
    const window = bytesPerSecond ~/ 10; // 100 ms
    var loud = 0;
    for (var i = 0; i + window <= pcm.length; i += window) {
      if (rms(pcm, i, i + window) >= silenceLevel) loud++;
    }
    return loud >= 4;
  }
}

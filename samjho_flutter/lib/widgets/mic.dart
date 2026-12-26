import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:record/record.dart';

import '../client.dart';

/// Streams the teacher's microphone to the server as 16 kHz mono PCM16.
class TeacherMic {
  TeacherMic(this.code, this.teacherKey);
  final String code;
  final String teacherKey;

  final _rec = AudioRecorder();
  StreamController<ByteData>? _out;
  StreamSubscription<Uint8List>? _sub;
  Future<void>? _call;

  /// Loudness 0..1 of the latest audio, for the level meter.
  final level = StreamController<double>.broadcast();
  bool get isOn => _out != null;

  Future<void> start({required void Function(Object) onError}) async {
    if (isOn) return;
    if (!await _rec.hasPermission()) {
      throw StateError('Microphone permission was not given.');
    }
    final audio = await _rec.startStream(
      const RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: 16000,
        numChannels: 1,
        echoCancel: true,
        noiseSuppress: true,
      ),
    );
    final out = StreamController<ByteData>();
    _out = out;
    _sub = audio.listen((bytes) {
      out.add(ByteData.sublistView(bytes));
      level.add(_rms(bytes));
    });
    _call = client.lesson.teach(code, teacherKey, out.stream).catchError((
      Object e,
    ) {
      onError(e);
      unawaited(stop());
    });
  }

  Future<void> stop() async {
    final out = _out;
    if (out == null) return;
    _out = null;
    await _sub?.cancel();
    _sub = null;
    try {
      await _rec.stop();
    } catch (_) {}
    out.add(ByteData(0)); // "stopped speaking"
    await out.close();
    level.add(0);
    // Let the last line finish captioning, but never hang the UI.
    await _call?.timeout(const Duration(seconds: 25), onTimeout: () {});
  }

  static double _rms(Uint8List b) {
    final d = ByteData.sublistView(b);
    var sum = 0.0;
    var n = 0;
    for (var i = 0; i + 1 < b.length; i += 2) {
      final s = d.getInt16(i, Endian.little) / 32768.0;
      sum += s * s;
      n++;
    }
    return n == 0 ? 0 : min(1, sqrt(sum / n) * 6);
  }

  Future<void> dispose() async {
    await stop();
    await level.close();
    _rec.dispose();
  }
}

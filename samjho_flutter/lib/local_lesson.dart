import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:samjho_client/samjho_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Replays the recorded demo class, following the server's timing.
///
/// Browser storage holds only the start time and the viewer's own taps. Every
/// tab works out the rest from the clock, so teacher and student tabs agree.
class LocalLesson {
  LocalLesson({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  static final _rng = Random.secure();
  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _every = Duration(milliseconds: 300);
  static const tapCooldown = Duration(seconds: 10);
  static const _tapGap = 350;

  static Map<String, dynamic>? _demo;
  static Future<Map<String, dynamic>> _recording() async => _demo ??=
      jsonDecode(
            await rootBundle.loadString('assets/demo_class.json'),
          )
          as Map<String, dynamic>;

  static String _token(int n) =>
      List.generate(n, (_) => _alphabet[_rng.nextInt(_alphabet.length)]).join();
  static String _key(String code) =>
      'local_class_${code.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '')}';

  Future<SharedPreferences> _store() async {
    final p = await SharedPreferences.getInstance();
    await p.reload(); // pick up taps made in other tabs
    return p;
  }

  Future<Map<String, dynamic>> _class(String code) async {
    final raw = (await _store()).getString(_key(code));
    if (raw == null) {
      throw SamjhoException(
        message:
            'No class found with code $code in this browser. This copy only '
            'works between tabs of the same browser.',
      );
    }
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<ClassCreated> startDemo() async {
    final code = _token(6);
    await (await _store()).setString(
      _key(code),
      jsonEncode({'start': _now().millisecondsSinceEpoch, 'taps': []}),
    );
    return ClassCreated(code: code, teacherKey: _token(24));
  }

  Future<RoomInfo> getClass(String code) async {
    final saved = await _class(code);
    final demo = await _recording();
    final start = saved['start'] as int;
    final elapsed = _now().millisecondsSinceEpoch - start;
    final lines = (demo['lines'] as List).cast<Map<String, dynamic>>();
    final recorded = demo['lost'] as Map<String, dynamic>;
    final own = (saved['taps'] as List).cast<Map<String, dynamic>>();

    var at = 3000;
    var total = 0;
    final captions = <CaptionView>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      at += (line['gapMs'] as int).clamp(1500, 6000);
      final count = recorded['${i + 1}'] as int? ?? 0;
      if (elapsed >= at) {
        final lost =
            ((elapsed - at) ~/ _tapGap).clamp(0, count) +
            own.where((t) => t['seq'] == i + 1).length;
        total += lost;
        captions.add(
          CaptionView(
            seq: i + 1,
            at: DateTime.fromMillisecondsSinceEpoch(start + at),
            source: line['source'] as String,
            sourceLang: line['sourceLang'] as String,
            translations: Map<String, String>.from(line['translations'] as Map),
            lost: lost,
          ),
        );
      }
      at += count * _tapGap;
    }
    return RoomInfo(
      code: code,
      title: demo['title'] as String,
      status: elapsed >= at + 3000 ? 'ended' : 'live',
      languages: List<String>.from(demo['languages'] as List),
      captions: captions,
      lostTotal: total,
    );
  }

  /// The changes since the last look, in the server's update format.
  Stream<RoomUpdate> watch(String code) async* {
    var before = await getClass(code);
    while (true) {
      await Future<void>.delayed(_every);
      final now = await getClass(code);
      final lostBefore = {for (final c in before.captions) c.seq: c.lost};
      for (final c in now.captions) {
        if (!lostBefore.containsKey(c.seq)) {
          yield RoomUpdate(kind: 'caption', caption: c);
        }
        if ((lostBefore[c.seq] ?? 0) != c.lost) {
          yield RoomUpdate(
            kind: 'lost',
            seq: c.seq,
            lost: c.lost,
            lostTotal: now.lostTotal,
          );
        }
      }
      if (now.status != before.status) {
        yield RoomUpdate(kind: 'status', status: now.status);
        yield RoomUpdate(kind: 'recap');
      }
      before = now;
    }
  }

  Future<List<String>> pickLanguage(String code, String lang) async {
    final languages = (await getClass(code)).languages;
    if (!languages.contains(lang)) {
      throw SamjhoException(
        message: 'This recorded class has no captions in that language.',
      );
    }
    return languages;
  }

  Future<void> lost(String code, String studentId, int seq) async {
    final info = await getClass(code);
    if (info.status != 'live') {
      throw SamjhoException(message: 'This class has ended.');
    }
    if (!info.captions.any((c) => c.seq == seq)) {
      throw SamjhoException(message: 'Wait for the first line, then tap.');
    }
    final saved = await _class(code);
    final now = _now().millisecondsSinceEpoch;
    final taps = saved['taps'] as List;
    final tooSoon = taps.any(
      (t) =>
          t['student'] == studentId &&
          now - (t['at'] as int) < tapCooldown.inMilliseconds,
    );
    if (tooSoon) return;
    taps.add({'student': studentId, 'seq': seq, 'at': now});
    await (await _store()).setString(_key(code), jsonEncode(saved));
  }

  /// The recap recorded with the class; null until the class has ended.
  Future<List<RecapPoint>?> getRecap(String code, String lang) async {
    final info = await getClass(code);
    if (info.status != 'ended') return null;
    final recap = (await _recording())['recap'] as Map<String, dynamic>;
    final lostBySeq = {for (final c in info.captions) c.seq: c.lost};
    return [
      for (final p
          in ((recap[lang] ?? recap['en']) as List)
              .cast<Map<String, dynamic>>())
        RecapPoint(
          seq: p['seq'] as int,
          lost: lostBySeq[p['seq']] ?? 0,
          said: p['said'] as String,
          explain: p['explain'] as String,
        ),
    ];
  }
}

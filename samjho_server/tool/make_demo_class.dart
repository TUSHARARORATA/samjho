// Makes the demo class by running a real lesson through a running local
// server: synthetic speech in, real AI captions out, scripted "I'm lost"
// taps, real recap. Writes assets/demo_class.json for startDemo to replay.
//
// Usage (server running on :8080): dart run tool/make_demo_class.dart <lesson.pcm> <lines>
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:samjho_client/samjho_client.dart';

Future<void> main(List<String> args) async {
  final pcm = File(args[0]).readAsBytesSync();
  final expectedLines = int.parse(args[1]);
  final client = Client('http://localhost:8080/');
  const langs = ['hi', 'ta', 'bn', 'mr', 'en'];
  // Scripted taps: line number -> students who tap "I'm lost".
  const taps = {4: 5, 5: 8, 6: 2};

  final c = await client.lesson.createClass('Class 9 Science: Photosynthesis');
  for (final l in langs) {
    await client.lesson.pickLanguage(c.code, l);
  }
  stdout.writeln('class ${c.code}');

  final started = DateTime.now();
  Stream<ByteData> mic() async* {
    // Real time: 100 ms packets, like a browser.
    for (var i = 0; i < pcm.length; i += 3200) {
      final end = i + 3200 > pcm.length ? pcm.length : i + 3200;
      yield ByteData.sublistView(Uint8List.fromList(pcm.sublist(i, end)));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    yield ByteData(0);
  }

  // Tap while the class is live, as soon as each target line appears.
  final tapped = <int>{};
  final updatesPerLine = <int, int>{};
  final updates = client.lesson.watch(c.code).listen((u) async {
    if (u.kind == 'notice') {
      final ms = DateTime.now().difference(started).inMilliseconds;
      stdout.writeln('NOTICE $ms ms: ${u.message}');
    }
    final seq = u.caption?.seq;
    if (u.kind == 'caption' && seq != null) {
      updatesPerLine[seq] = (updatesPerLine[seq] ?? 0) + 1;
    }
    if (u.kind == 'caption' &&
        seq != null &&
        taps.containsKey(seq) &&
        tapped.add(seq)) {
      for (var t = 0; t < taps[seq]!; t++) {
        await client.lesson.lost(c.code, 'recorder-$seq-$t-abcdef', seq);
      }
    }
  });

  await client.lesson.teach(c.code, c.teacherKey, mic());
  final seconds = DateTime.now().difference(started).inMilliseconds / 1000;
  await Future<void>.delayed(const Duration(seconds: 2));
  await client.lesson.endClass(c.code, c.teacherKey);
  // The recap is built in the background; wait for it.
  for (var i = 0; i < 60; i++) {
    if (await client.lesson.getRecap(c.code, 'en') != null) break;
    await Future<void>.delayed(const Duration(seconds: 2));
  }
  stdout.writeln('updates per line (2 = polished): $updatesPerLine');
  await updates.cancel();

  final info = await client.lesson.getClass(c.code);
  stdout.writeln(
    'captions ${info.captions.length} (expected ~$expectedLines), '
    'lost ${info.lostTotal}, audio ${seconds.toStringAsFixed(1)} s',
  );
  final recap = <String, Object>{};
  for (final l in langs) {
    final points = await client.lesson.getRecap(c.code, l) ?? [];
    recap[l] = [
      for (final p in points)
        {'seq': p.seq, 'said': p.said, 'explain': p.explain},
    ];
  }
  DateTime? prev;
  final lines = [
    for (final cap in info.captions)
      {
        'source': cap.source,
        'sourceLang': cap.sourceLang,
        'translations': cap.translations,
        'gapMs': () {
          final gap = prev == null
              ? 3000
              : cap.at.difference(prev!).inMilliseconds;
          prev = cap.at;
          return gap;
        }(),
      },
  ];
  final demo = {
    'title': 'Demo: Class 9 Science: Photosynthesis',
    'recordedFrom':
        'class ${c.code}, ${DateTime.now().toUtc().toIso8601String()}',
    'languages': langs,
    'lines': lines,
    'lost': {
      for (final cap in info.captions)
        if (cap.lost > 0) '${cap.seq}': cap.lost,
    },
    'recap': recap,
  };
  File(
    'assets/demo_class.json',
  ).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(demo));
  for (final cap in info.captions) {
    stdout.writeln(
      '${cap.seq} [${cap.sourceLang}] lost=${cap.lost} ${cap.source}',
    );
    stdout.writeln('    ta: ${cap.translations['ta']}');
  }
  client.close();
}

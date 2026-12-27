import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:samjho_server/src/generated/protocol.dart';
import 'package:samjho_server/src/samjho/ai.dart';
import 'package:samjho_server/src/samjho/lesson_endpoint.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Stands in for the slower, better model.
class PolishAi implements Ai {
  @override
  Future<String> generate(
    String prompt, {
    Uint8List? wav,
    Duration? timeout,
  }) async =>
      '{"lang":"en","text":"Light bends.","translations":{"ta":"ஒளி வளைகிறது"}}';
}

/// Stands in for Gemini: answers by prompt type, counts calls.
class FakeAi implements Ai {
  int audioCalls = 0;
  final List<int> audioSeconds = [];
  @override
  Future<String> generate(
    String prompt, {
    Uint8List? wav,
    Duration? timeout,
  }) async {
    if (prompt.contains('Moments where students got lost')) {
      return '{"en":[{"seq":1,"said":"Plants make food","explain":"Leaves cook food using sunlight."}],'
          '"ta":[{"seq":1,"said":"தாவரங்கள்","explain":"இலைகள் உணவு"}]}';
    }
    if (wav != null) {
      audioCalls++;
      audioSeconds.add(((wav.length - 44) / 32000).round());
      return '{"lang":"hi","text":"पंक्ति $audioCalls","translations":'
          '{"ta":"வரி $audioCalls","en":"line $audioCalls"}}';
    }
    return '{"lang":"en","text":"typed","translations":{"ta":"தட்டச்சு"}}';
  }
}

Stream<ByteData> mic(List<int> pcm) async* {
  for (var i = 0; i < pcm.length; i += 3200) {
    final end = i + 3200 > pcm.length ? pcm.length : i + 3200;
    yield ByteData.sublistView(Uint8List.fromList(pcm.sublist(i, end)));
  }
  yield ByteData(0); // the app's "stopped speaking" signal
}

void main() {
  final hindi = File('test/fixtures/hi.pcm').readAsBytesSync();
  final english = File('test/fixtures/en.pcm').readAsBytesSync();
  final pause = List<int>.filled(32000, 0);

  withServerpod(
    'Lesson endpoint',
    rollbackDatabase: RollbackDatabase.disabled,
    (sb, endpoints) {
      late FakeAi ai;
      setUp(() => LessonEndpoint.aiOverride = ai = FakeAi());
      tearDown(() => LessonEndpoint.aiOverride = null);

      test(
        'speech becomes live captions in every picked language, in order',
        () async {
          final c = await endpoints.lesson.createClass(sb, 'Photosynthesis');
          await endpoints.lesson.pickLanguage(sb, c.code, 'ta');
          final langs = await endpoints.lesson.pickLanguage(sb, c.code, 'en');
          expect(langs, ['ta', 'en']);

          final updates = <RoomUpdate>[];
          final sub = endpoints.lesson.watch(sb, c.code).listen(updates.add);
          await Future<void>.delayed(const Duration(milliseconds: 200));

          await LessonEndpoint().teach(
            sb.build(),
            c.code,
            c.teacherKey,
            mic([...pause, ...hindi, ...pause, ...english, ...pause]),
          );
          await Future<void>.delayed(const Duration(milliseconds: 200));
          await sub.cancel();

          final info = await endpoints.lesson.getClass(sb, c.code);
          expect(ai.audioCalls, greaterThanOrEqualTo(2));
          expect(
            info.captions.map((x) => x.seq),
            List.generate(info.captions.length, (i) => i + 1),
          );
          expect(info.captions.first.translations['ta'], 'வரி 1');
          expect(info.captions.first.sourceLang, 'hi');
          expect(
            updates.where((u) => u.kind == 'caption').length,
            info.captions.length,
          );
          // No chunk is longer than the 7 s cap.
          expect(ai.audioSeconds.every((s) => s <= 7), isTrue);
        },
      );

      test('a better translation replaces the fast one in place', () async {
        LessonEndpoint.polishOverride = PolishAi();
        addTearDown(() => LessonEndpoint.polishOverride = null);
        final c = await endpoints.lesson.createClass(sb, 'Optics');
        await endpoints.lesson.pickLanguage(sb, c.code, 'ta');
        final updates = <RoomUpdate>[];
        final sub = endpoints.lesson.watch(sb, c.code).listen(updates.add);
        await Future<void>.delayed(const Duration(milliseconds: 200));
        await endpoints.lesson.typeLine(
          sb,
          c.code,
          c.teacherKey,
          'Light bends.',
        );
        await endpoints.lesson.lost(sb, c.code, 'student-cccc', 1);
        // The recap job waits for the polish to finish.
        await endpoints.lesson.endClass(sb, c.code, c.teacherKey);
        await LessonEndpoint.recapJob(c.code);
        await Future<void>.delayed(const Duration(milliseconds: 200));
        await sub.cancel();

        final shown = updates
            .where((u) => u.kind == 'caption')
            .map((u) => u.caption!)
            .toList();
        expect(shown.map((x) => x.seq), [1, 1]);
        expect(shown.first.translations['ta'], 'தட்டச்சு');
        expect(shown.last.translations['ta'], 'ஒளி வளைகிறது');
        final info = await endpoints.lesson.getClass(sb, c.code);
        expect(info.captions.single.translations['ta'], 'ஒளி வளைகிறது');
        // The tap made before the polish is not lost.
        expect(info.captions.single.lost, 1);
      });

      test('silence makes no AI calls', () async {
        final c = await endpoints.lesson.createClass(sb, 'Quiet');
        await LessonEndpoint().teach(
          sb.build(),
          c.code,
          c.teacherKey,
          mic(List.filled(32000 * 5, 0)),
        );
        expect(ai.audioCalls, 0);
      });

      test('lost taps count per line, with a per-student cooldown', () async {
        final c = await endpoints.lesson.createClass(sb, 'Optics');
        await endpoints.lesson.typeLine(
          sb,
          c.code,
          c.teacherKey,
          'Light bends.',
        );
        await endpoints.lesson.lost(sb, c.code, 'student-aaaa', 1);
        await endpoints.lesson.lost(sb, c.code, 'student-aaaa', 1); // cooldown
        await endpoints.lesson.lost(sb, c.code, 'student-bbbb', 1);
        final info = await endpoints.lesson.getClass(sb, c.code);
        expect(info.captions.single.lost, 2);
        expect(info.lostTotal, 2);
      });

      test('ending the class builds a recap in each language', () async {
        final c = await endpoints.lesson.createClass(sb, 'Biology');
        await endpoints.lesson.pickLanguage(sb, c.code, 'ta');
        await endpoints.lesson.typeLine(
          sb,
          c.code,
          c.teacherKey,
          'Plants make food',
        );
        await endpoints.lesson.lost(sb, c.code, 'student-cccc', 1);
        await endpoints.lesson.endClass(sb, c.code, c.teacherKey);
        await LessonEndpoint.recapJob(c.code);

        final ta = await endpoints.lesson.getRecap(sb, c.code, 'ta');
        expect(ta!.single.explain, 'இலைகள் உணவு');
        expect(ta.single.lost, 1);
        // A language without its own recap falls back to English.
        final bn = await endpoints.lesson.getRecap(sb, c.code, 'bn');
        expect(bn!.single.explain, startsWith('Leaves'));
        expect((await endpoints.lesson.getClass(sb, c.code)).status, 'ended');
        expect(
          () => endpoints.lesson.lost(sb, c.code, 'student-dddd', 1),
          throwsA(isA<SamjhoException>()),
        );
      });

      test('only the teacher can speak, type or end the class', () async {
        final c = await endpoints.lesson.createClass(sb, 'Maths');
        expect(
          () => endpoints.lesson.typeLine(sb, c.code, 'wrong', 'hi'),
          throwsA(isA<SamjhoException>()),
        );
        expect(
          () => endpoints.lesson.endClass(sb, c.code, 'wrong'),
          throwsA(isA<SamjhoException>()),
        );
      });

      test('a class allows at most 6 languages', () async {
        final c = await endpoints.lesson.createClass(sb, 'Assembly');
        for (final l in ['hi', 'ta', 'te', 'bn', 'mr', 'kn']) {
          await endpoints.lesson.pickLanguage(sb, c.code, l);
        }
        expect(
          () => endpoints.lesson.pickLanguage(sb, c.code, 'ml'),
          throwsA(isA<SamjhoException>()),
        );
        expect(
          () => endpoints.lesson.pickLanguage(sb, c.code, 'xx'),
          throwsA(isA<SamjhoException>()),
        );
      });
    },
  );
}

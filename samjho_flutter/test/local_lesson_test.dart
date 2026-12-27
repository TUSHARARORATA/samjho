import 'package:flutter_test/flutter_test.dart';
import 'package:samjho/local_lesson.dart';
import 'package:samjho_client/samjho_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the recorded class plays to the end and shows its recap', () async {
    var now = DateTime(2027);
    final q = LocalLesson(now: () => now);
    final code = (await q.startDemo()).code;
    expect((await q.getClass(code)).captions, isEmpty);
    expect(await q.getRecap(code, 'ta'), isNull);
    expect(q.lost(code, 'student-1', 1), throwsA(isA<SamjhoException>()));

    now = now.add(const Duration(minutes: 2));
    final end = await q.getClass(code);
    expect([end.status, end.captions.length, end.lostTotal], ['ended', 7, 15]);
    for (final c in end.captions) {
      for (final l in end.languages) {
        expect(c.translations[l], isNotEmpty);
      }
    }
    final recap = await q.getRecap(code, 'ta');
    expect([for (final p in recap!) p.lost], [5, 8, 2]);
    expect(q.lost(code, 'student-1', 1), throwsA(isA<SamjhoException>()));
  });

  test('a tap in one tab counts in another, once per 10 seconds', () async {
    var now = DateTime(2027);
    final a = LocalLesson(now: () => now), b = LocalLesson(now: () => now);
    final code = (await a.startDemo()).code;
    now = now.add(const Duration(seconds: 7));
    final seq = (await a.getClass(code)).captions.last.seq;
    await b.lost(code, 'student-1', seq);
    await b.lost(code, 'student-1', seq); // too soon, ignored
    expect((await a.getClass(code)).lostTotal, 1);
    now = now.add(const Duration(seconds: 11));
    await b.lost(code, 'student-1', seq);
    expect((await a.getClass(code)).lostTotal, greaterThanOrEqualTo(2));
    expect(b.getClass('NOPE42'), throwsA(isA<SamjhoException>()));
    expect(b.pickLanguage(code, 'kn'), throwsA(isA<SamjhoException>()));
  });
}

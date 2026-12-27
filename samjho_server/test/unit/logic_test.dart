import 'dart:io';
import 'dart:typed_data';

import 'package:samjho_server/src/generated/protocol.dart';
import 'package:samjho_server/src/samjho/audio.dart';
import 'package:samjho_server/src/samjho/lesson_endpoint.dart';
import 'package:samjho_server/src/samjho/languages.dart';
import 'package:samjho_server/src/samjho/prompts.dart';
import 'package:test/test.dart';

Uint8List silence(double seconds) =>
    Uint8List((seconds * bytesPerSecond).toInt() & ~1);

void main() {
  final hindi = File('test/fixtures/hi.pcm').readAsBytesSync();
  final english = File('test/fixtures/en.pcm').readAsBytesSync();

  group('Chunker', () {
    test('pure silence costs no AI calls', () {
      final c = Chunker();
      final out = [
        for (var i = 0; i < 50; i++) ...c.add(silence(0.2)),
      ];
      expect(out, isEmpty);
      expect(c.flush(), isNull);
    });

    test('two spoken sentences with a pause become separate chunks', () {
      final c = Chunker();
      final stream = [...hindi, ...silence(0.8), ...english, ...silence(0.8)];
      final chunks = <Uint8List>[];
      // Feed it the way a browser does: ~100 ms packets.
      for (var i = 0; i < stream.length; i += 3200) {
        final end = i + 3200 > stream.length ? stream.length : i + 3200;
        chunks.addAll(c.add(Uint8List.fromList(stream.sublist(i, end))));
      }
      final last = c.flush();
      if (last != null) chunks.add(last);
      expect(chunks.length, greaterThanOrEqualTo(2));
      for (final chunk in chunks) {
        expect(chunk.length / bytesPerSecond, lessThanOrEqualTo(7.01));
      }
      final total = chunks.fold<int>(0, (s, c) => s + c.length);
      // Nearly all speech is kept (only trailing quiet is dropped).
      expect(total, greaterThan((hindi.length + english.length) * 0.9));
    });
  });

  test('WAV header describes 16 kHz mono PCM16', () {
    final wav = wavFromPcm(Uint8List(32000));
    final d = ByteData.sublistView(wav);
    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(String.fromCharCodes(wav.sublist(8, 12)), 'WAVE');
    expect(d.getUint32(24, Endian.little), 16000);
    expect(d.getUint16(22, Endian.little), 1);
    expect(d.getUint32(40, Endian.little), 32000);
    expect(wav.length, 32044);
  });

  group('parseCaption', () {
    test('reads fenced JSON and keeps only asked languages', () {
      final r = parseCaption(
        '```json\n{"lang":"hi","text":"पौधे भोजन बनाते हैं",'
        '"translations":{"ta":"தாவரங்கள் உணவு தயாரிக்கின்றன","fr":"x"}}\n```',
        ['hi', 'ta'],
      )!;
      expect(r.sourceLang, 'hi');
      expect(r.translations.keys, unorderedEquals(['hi', 'ta']));
      expect(r.translations['hi'], 'पौधे भोजन बनाते हैं');
    });
    test('empty speech gives no caption', () {
      expect(parseCaption('{"lang":"en","text":"  "}', ['en']), isNull);
    });
    test('garbage is an error, not a blank caption', () {
      expect(
        () => parseCaption('sorry, I cannot', ['en']),
        throwsFormatException,
      );
    });
  });

  Caption cap(int seq, int lost) => Caption(
    roomId: 1,
    seq: seq,
    at: DateTime.utc(2027),
    source: 'line $seq',
    sourceLang: 'en',
    translations: {},
    lost: lost,
  );

  test('recap picks the three most confusing lines, in spoken order', () {
    final picked = pickMoments([
      cap(1, 0),
      cap(2, 5),
      cap(3, 1),
      cap(4, 7),
      cap(5, 2),
    ]);
    expect(picked.map((c) => c.seq), [2, 4, 5]);
  });

  test('recap parsing ignores moments the model made up', () {
    final out = parseRecap(
      '{"en":[{"seq":2,"said":"a","explain":"b"},{"seq":99,"said":"x","explain":"y"}],'
      '"hi":[{"seq":2,"said":"अ","explain":"ब"}]}',
      ['en', 'hi', 'ta'],
      [cap(2, 5)],
    );
    expect(out.keys, unorderedEquals(['en', 'hi']));
    expect(out['en']!.single.seq, 2);
    expect(out['en']!.single.lost, 5);
  });

  test('broken \\u escapes from the model are repaired, not fatal', () {
    const reply =
        r'{"lang":"hi","text":"\u092a\u0924","translations":{"ta":"\u0B9நீர்"}}';
    final r = parseCaption(reply, ['hi', 'ta']);
    expect(r!.source, 'पत');
    expect(r.translations['ta'], 'நீர்');
  });

  test('translations in the wrong script are rejected', () {
    expect(scriptOk('ta', 'ஒளி வினையில், நீர் பிளவுபட்டு'), isTrue);
    expect(scriptOk('ta', 'Calvin cycle-யில் glucose உருவாகிறது.'), isTrue);
    expect(scriptOk('ta', 'கார்பன் டைஒக்சைடு즙 பயன்படுத்தி'), isFalse);
    expect(scriptOk('mr', 'पाणी ವಿಭಜನೆ ہوتے आणि'), isFalse);
    expect(scriptOk('bn', 'পাতায় ক্লোরোফিল থাকে।'), isTrue);
    expect(scriptOk('hi', 'Plants make food'), isFalse);
    expect(scriptOk('en', 'Plants make food'), isTrue);
    final r = parseCaption(
      '{"lang":"en","text":"Water","translations":{"ta":"நீர்","mr":"ಪಾಣಿ"}}',
      ['ta', 'mr'],
    );
    expect(r!.translations.keys, ['ta']);
  });

  test('a recap point in the wrong script falls back to English', () {
    final moments = [
      Caption(
        roomId: 1,
        seq: 4,
        at: DateTime.now(),
        source: 'Water is split.',
        sourceLang: 'en',
        translations: {},
        lost: 3,
      ),
    ];
    final r = parseRecap(
      '{"en":[{"seq":4,"said":"Water is split.","explain":"Plants split water."}],'
      '"mr":[{"seq":4,"said":"x","explain":"सூர்यप्रकाश"}],'
      '"hi":[{"seq":4,"said":"x","explain":"पौधे पानी तोड़ते हैं।"}]}',
      ['en', 'mr', 'hi'],
      moments,
    );
    expect(r['mr']!.single.explain, 'Plants split water.');
    expect(r['hi']!.single.explain, 'पौधे पानी तोड़ते हैं।');
  });
}

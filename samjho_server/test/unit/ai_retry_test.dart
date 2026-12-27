import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:samjho_server/src/samjho/ai.dart';
import 'package:test/test.dart';

http.Response ok(String text) => http.Response(
  jsonEncode({
    'candidates': [
      {
        'content': {
          'parts': [
            {'text': text},
          ],
        },
      },
    ],
  }),
  200,
);

void main() {
  test('a busy model (503) is retried before giving up', () async {
    var calls = 0;
    final ai = GeminiAi(
      'test',
      models: ['m1'],
      client: MockClient((_) async {
        calls++;
        return calls == 1 ? http.Response('busy', 503) : ok('{"a":1}');
      }),
    );
    expect(await ai.generate('p'), '{"a":1}');
    expect(calls, 2);
  });

  test('a model that stays busy falls through to the next one', () async {
    final seen = <String>[];
    final ai = GeminiAi(
      'test',
      models: ['m1', 'm2'],
      client: MockClient((req) async {
        final model = req.url.path.split('/').last.split(':').first;
        seen.add(model);
        return model == 'm1' ? http.Response('busy', 503) : ok('{"b":2}');
      }),
    );
    expect(await ai.generate('p'), '{"b":2}');
    expect(seen, ['m1', 'm1', 'm2']);
  });
}

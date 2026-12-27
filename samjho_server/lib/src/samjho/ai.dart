import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// What the class needs from an AI model. Tests swap in a fake.
abstract class Ai {
  /// Sends a prompt (and optional WAV audio) and returns the model's text.
  Future<String> generate(String prompt, {Uint8List? wav, Duration? timeout});
}

class AiUnavailable implements Exception {
  AiUnavailable(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Calls the Gemini API. Tries each model in turn, so a busy or retired
/// model falls through to the next one instead of breaking the class.
class GeminiAi implements Ai {
  GeminiAi(
    this.apiKey, {
    List<String>? models,
    http.Client? client,
    this.think = false,
  }) : models = models ?? defaultModels(),
       _http = client ?? http.Client();

  final String apiKey;

  /// Let the model think (slower, better). Off for live captions.
  final bool think;
  final List<String> models;
  final http.Client _http;

  /// Lite first: fastest, and the free tier allows the most calls.
  static List<String> defaultModels() {
    final env = Platform.environment['SAMJHO_MODELS'];
    if (env != null && env.trim().isNotEmpty) {
      return env
          .split(',')
          .map((m) => m.trim())
          .where((m) => m.isNotEmpty)
          .toList();
    }
    // 3.1 Flash-Lite measured fastest (1-2 s a line) with the cleanest
    // Indian-language output on real class audio; the others are fallbacks.
    return const [
      'gemini-3.1-flash-lite',
      'gemini-3.5-flash-lite',
      'gemini-flash-lite-latest',
    ];
  }

  /// Models for the second pass: re-translating each line from its text,
  /// and the recap.
  static List<String> polishModels() {
    final env = Platform.environment['SAMJHO_POLISH_MODELS'];
    if (env != null && env.trim().isNotEmpty) {
      return env
          .split(',')
          .map((m) => m.trim())
          .where((m) => m.isNotEmpty)
          .toList();
    }
    // Translating text alone is cleaner than translating while also
    // transcribing audio. Lite models keep within the free daily quota
    // (full Flash allows only ~20 calls a day on the free tier).
    return const ['gemini-3.1-flash-lite', 'gemini-3.5-flash-lite'];
  }

  /// Which thinking setting each model accepted (0 budget, 1 level, 2 none).
  final Map<String, int> _thinkingMode = {};

  @override
  Future<String> generate(
    String prompt, {
    Uint8List? wav,
    Duration? timeout,
  }) async {
    final errors = <String>[];
    // One deadline for the whole call, shared by retries and fallbacks.
    final deadline = DateTime.now().add(timeout ?? const Duration(seconds: 25));
    for (final model in models) {
      // Busy (503) or rate-limited (429): wait a moment and try once more
      // before moving to the next model.
      for (var attempt = 0; attempt < 2; attempt++) {
        final left = deadline.difference(DateTime.now());
        if (left <= Duration.zero) {
          throw AiUnavailable('AI timed out (${errors.join('; ')})');
        }
        try {
          return await _call(model, prompt, wav).timeout(left);
        } on TimeoutException {
          errors.add('$model: timed out');
          break;
        } on _Busy catch (e) {
          errors.add('$model: ${e.status}');
          if (attempt == 0) {
            await Future<void>.delayed(const Duration(milliseconds: 800));
          }
        } catch (e) {
          errors.add('$model: $e');
          break;
        }
      }
    }
    throw AiUnavailable('All AI models failed (${errors.join('; ')})');
  }

  Future<String> _call(String model, String prompt, Uint8List? wav) async {
    final parts = <Map<String, Object>>[
      {'text': prompt},
      if (wav != null)
        {
          'inline_data': {'mime_type': 'audio/wav', 'data': base64Encode(wav)},
        },
    ];
    // Thinking slows captions down. Gemini 2.x takes a budget of 0; Gemini 3
    // takes a level instead. Try them in that order and remember what works.
    Future<http.Response> send(int mode) => _http.post(
      Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
      ),
      headers: {
        'content-type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: jsonEncode({
        'contents': [
          {'role': 'user', 'parts': parts},
        ],
        'generationConfig': {
          'temperature': 0.2,
          'responseMimeType': 'application/json',
          if (mode == 0) 'thinkingConfig': {'thinkingBudget': 0},
          if (mode == 1) 'thinkingConfig': {'thinkingLevel': 'minimal'},
        },
      }),
    );

    var mode = think ? 2 : (_thinkingMode[model] ?? 0);
    var res = await send(mode);
    while (res.statusCode == 400 && mode < 2) {
      mode++;
      res = await send(mode);
    }
    if (!think) _thinkingMode[model] = mode;
    if (res.statusCode == 503 || res.statusCode == 429) {
      throw _Busy(res.statusCode);
    }
    if (res.statusCode != 200) {
      // Never echo the request: it carries the key in a header only, but
      // keep error text short anyway.
      final body = res.body.length > 200
          ? res.body.substring(0, 200)
          : res.body;
      throw HttpException('HTTP ${res.statusCode}: $body');
    }
    final j = jsonDecode(res.body) as Map<String, dynamic>;
    final candidates = j['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw const FormatException('No candidates');
    }
    final content = (candidates.first as Map)['content'] as Map?;
    final ps = (content?['parts'] as List?) ?? const [];
    final text = ps
        .whereType<Map>()
        .where((p) => p['thought'] != true)
        .map((p) => p['text'] as String? ?? '')
        .join();
    if (text.trim().isEmpty) throw const FormatException('Empty reply');
    return text;
  }
}

class _Busy implements Exception {
  const _Busy(this.status);
  final int status;
}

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
  GeminiAi(this.apiKey, {List<String>? models, http.Client? client})
    : models = models ?? defaultModels(),
      _http = client ?? http.Client();

  final String apiKey;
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
    return const [
      'gemini-flash-lite-latest',
      'gemini-2.5-flash-lite',
      'gemini-flash-latest',
      'gemini-2.5-flash',
    ];
  }

  /// Models that rejected the "no thinking" setting; asked without it next time.
  final Set<String> _noThinkingConfig = {};

  @override
  Future<String> generate(
    String prompt, {
    Uint8List? wav,
    Duration? timeout,
  }) async {
    final errors = <String>[];
    for (final model in models) {
      try {
        return await _call(
          model,
          prompt,
          wav,
        ).timeout(timeout ?? const Duration(seconds: 25));
      } on TimeoutException {
        errors.add('$model: timed out');
      } catch (e) {
        errors.add('$model: $e');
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
    Future<http.Response> send(bool noThinking) => _http.post(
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
          if (noThinking) 'thinkingConfig': {'thinkingBudget': 0},
        },
      }),
    );

    var noThinking = !_noThinkingConfig.contains(model);
    var res = await send(noThinking);
    if (res.statusCode == 400 && noThinking && res.body.contains('hinking')) {
      _noThinkingConfig.add(model);
      res = await send(false);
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

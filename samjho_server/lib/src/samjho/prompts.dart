import 'dart:convert';

import 'languages.dart';

/// One transcribed and translated line.
class CaptionResult {
  CaptionResult(this.source, this.sourceLang, this.translations);
  final String source;
  final String sourceLang;
  final Map<String, String> translations;
}

String _langList(List<String> langs) =>
    langs.map((c) => '"$c" (${languageNames[c] ?? c})').join(', ');

String captionPrompt(List<String> langs, String previous) =>
    '''
You are the live captioner for a classroom in India. The teacher may speak
English, Hindi, Hinglish or another Indian language.

1. Transcribe exactly what the teacher says in this audio clip, word for
   word, in the language and script they used: English in English letters,
   Hindi in Devanagari, and so on. Teachers switch language from one line to
   the next, so decide the language from this clip's audio alone. Never
   write English words in another script, never summarise, never add words.
2. Translate it into each of these languages: ${_langList(langs)}.
   Keep technical terms (like "photosynthesis") recognisable; write each
   translation in that language's own script.

The previous line is given only so you can spell names and terms the same
way. It may be in a different language. Do not repeat or continue it:
"$previous"

If the clip has no clear speech, return an empty "text".
Write every script as plain characters, never as \\u escapes.
Reply with JSON only:
{"lang": "<code of the spoken language>", "text": "<transcript>",
 "translations": {"<code>": "<translation>", ...}}
''';

String textPrompt(List<String> langs, String text) =>
    '''
Translate this line a teacher in India just said into each of these
languages: ${_langList(langs)}. Keep technical terms recognisable and use each
language's own script.

Line: "$text"

Write every script as plain characters, never as \\u escapes.
Reply with JSON only:
{"lang": "<code of the line's language>", "text": "<the line, unchanged>",
 "translations": {"<code>": "<translation>", ...}}
''';

String recapPrompt(
  List<String> langs,
  String transcript,
  List<({int seq, int lost, String said})> moments,
) =>
    '''
You help a teacher in India follow up after class. Students tapped "I'm lost"
at the moments below. For each moment, write a short, simpler re-explanation
(2-3 sentences, plain words, one everyday example if it helps) that a student
could read after class. Use the full transcript for context.
Every fact and every example must be scientifically correct for the subject
(a wrong comparison is worse than none). If no everyday example is accurate,
leave it out.

Write it in each of these languages: ${_langList(langs)}.

Transcript:
$transcript

Moments where students got lost:
${moments.map((m) => '- seq ${m.seq} (${m.lost} taps): "${m.said}"').join('\n')}

Write every script as plain characters, never as \\u escapes.
Reply with JSON only:
{"<lang code>": [{"seq": <seq>, "said": "<the line, in this language>",
   "explain": "<re-explanation, in this language>"}, ...], ...}
''';

/// Pulls a JSON object out of a model reply, even if wrapped in ``` fences.
Map<String, dynamic> parseJsonObject(String reply) {
  var s = reply.trim();
  final start = s.indexOf('{');
  final end = s.lastIndexOf('}');
  if (start < 0 || end <= start) {
    throw FormatException('No JSON object in reply');
  }
  s = s.substring(start, end + 1);
  try {
    return jsonDecode(s) as Map<String, dynamic>;
  } on FormatException {
    // Models sometimes write Indian scripts as broken \u escapes (too few
    // hex digits). Drop just the broken ones and try again.
    final fixed = s.replaceAll(
      RegExp(r'\\u(?![0-9a-fA-F]{4})[0-9a-fA-F]{0,3}'),
      '',
    );
    return jsonDecode(fixed) as Map<String, dynamic>;
  }
}

CaptionResult? parseCaption(String reply, List<String> langs) {
  final j = parseJsonObject(reply);
  final text = (j['text'] as String? ?? '').trim();
  if (text.isEmpty) return null;
  var lang = (j['lang'] as String? ?? '').trim().toLowerCase();
  if (!isSupportedLanguage(lang)) lang = 'en';
  final raw = (j['translations'] as Map?) ?? const {};
  final translations = <String, String>{
    for (final code in langs)
      if (raw[code] is String &&
          (raw[code] as String).trim().isNotEmpty &&
          scriptOk(code, (raw[code] as String).trim()))
        code: (raw[code] as String).trim(),
  };
  // The spoken language never needs translating.
  if (langs.contains(lang)) translations[lang] = text;
  return CaptionResult(text, lang, translations);
}

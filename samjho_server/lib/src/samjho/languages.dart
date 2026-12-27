/// Languages a student can pick. Codes are ISO 639-1.
const languageNames = <String, String>{
  'en': 'English',
  'hi': 'Hindi',
  'bn': 'Bengali',
  'ta': 'Tamil',
  'te': 'Telugu',
  'mr': 'Marathi',
  'kn': 'Kannada',
  'ml': 'Malayalam',
  'gu': 'Gujarati',
  'pa': 'Punjabi',
  'ur': 'Urdu',
  'or': 'Odia',
};

/// At most this many target languages per class, to keep each AI call small.
const maxLanguages = 6;

bool isSupportedLanguage(String code) => languageNames.containsKey(code);

/// Unicode blocks of each language's own script.
const _scripts = <String, List<(int, int)>>{
  'hi': [(0x0900, 0x097F)],
  'mr': [(0x0900, 0x097F)],
  'bn': [(0x0980, 0x09FF)],
  'pa': [(0x0A00, 0x0A7F)],
  'gu': [(0x0A80, 0x0AFF)],
  'or': [(0x0B00, 0x0B7F)],
  'ta': [(0x0B80, 0x0BFF)],
  'te': [(0x0C00, 0x0C7F)],
  'kn': [(0x0C80, 0x0CFF)],
  'ml': [(0x0D00, 0x0D7F)],
  'ur': [
    (0x0600, 0x06FF),
    (0x0750, 0x077F),
    (0xFB50, 0xFDFF),
    (0xFE70, 0xFEFF),
  ],
  'en': [],
};

/// False when [text] has letters from a script other than [lang]'s own.
/// English (Latin) words are always allowed, since technical terms are kept.
/// Catches model slips like Kannada letters inside a Marathi line.
bool scriptOk(String lang, String text) {
  final own = _scripts[lang];
  if (own == null) return true;
  var ownLetters = 0;
  for (final r in text.runes) {
    if (r < 0x0370) continue; // ASCII, Latin, common punctuation
    if (r >= 0x2000 && r <= 0x206F) continue; // general punctuation, ZWJ
    if (r == 0x0964 || r == 0x0965) continue; // danda, used across scripts
    if (own.any((b) => r >= b.$1 && r <= b.$2)) {
      ownLetters++;
      continue;
    }
    return false;
  }
  // A translation into an Indian language should not be English only.
  return lang == 'en' || ownLetters > 0;
}

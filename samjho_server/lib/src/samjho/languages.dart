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

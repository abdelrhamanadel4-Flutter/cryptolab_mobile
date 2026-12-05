class LocalizedText {
  final String en;
  final String ar;

  const LocalizedText({required this.en, required this.ar});

  String resolve(String languageCode) {
    if (languageCode == 'ar') return ar.trim().isEmpty ? en : ar;
    return en;
  }
}

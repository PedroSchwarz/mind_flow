/// A language the learner practices hearing and saying in its lessons.
enum PracticeLanguage {
  english('en-US', 'English'),
  spanish('es-ES', 'Español'),
  portuguese('pt-BR', 'Português'),
  french('fr-FR', 'Français'),
  german('de-DE', 'Deutsch'),
  italian('it-IT', 'Italiano'),
  dutch('nl-NL', 'Nederlands'),
  polish('pl-PL', 'Polski'),
  swedish('sv-SE', 'Svenska'),
  russian('ru-RU', 'Русский'),
  turkish('tr-TR', 'Türkçe'),
  arabic('ar-SA', 'العربية'),
  hindi('hi-IN', 'हिन्दी'),
  japanese('ja-JP', '日本語'),
  korean('ko-KR', '한국어'),
  chinese('zh-CN', '中文');

  const PracticeLanguage(this.tag, this.nativeName);

  /// BCP 47, for the voice and the model.
  final String tag;

  /// What it calls itself, so it reads the same in every app language.
  final String nativeName;

  /// [tag] when listed; otherwise the first one in the same language, so
  /// "de" or "de-AT" still find German. `null` for anything else.
  static PracticeLanguage? fromTag(String? tag) {
    final String? wanted = tag?.trim().replaceAll('_', '-').toLowerCase();
    if (wanted == null || wanted.isEmpty) return null;
    final String base = wanted.split('-').first;
    return values.where((l) => l.tag.toLowerCase() == wanted).firstOrNull ??
        values.where((l) => l.tag.split('-').first == base).firstOrNull;
  }
}

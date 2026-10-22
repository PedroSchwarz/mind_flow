import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/domain/speech/speak_links.dart';

void main() {
  group('PracticeLanguage.fromTag', () {
    test('finds a listed tag', () {
      expect(PracticeLanguage.fromTag('de-DE'), PracticeLanguage.german);
      expect(PracticeLanguage.fromTag(' pt-br '), PracticeLanguage.portuguese);
    });

    test('falls back to the same language', () {
      expect(PracticeLanguage.fromTag('de'), PracticeLanguage.german);
      expect(PracticeLanguage.fromTag('de_AT'), PracticeLanguage.german);
      expect(PracticeLanguage.fromTag('pt-PT'), PracticeLanguage.portuguese);
    });

    test('is null for anything else', () {
      expect(PracticeLanguage.fromTag(null), isNull);
      expect(PracticeLanguage.fromTag(''), isNull);
      expect(PracticeLanguage.fromTag('tlh'), isNull);
    });
  });

  test('withoutSpeakLinks keeps the phrases and other links', () {
    expect(
      withoutSpeakLinks(
        'Say [Guten Morgen](speak:) or [Hallo](speak:de-DE), see '
        '[docs](https://example.com).',
      ),
      'Say Guten Morgen or Hallo, see [docs](https://example.com).',
    );
  });
}

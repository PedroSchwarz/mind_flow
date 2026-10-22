import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/domain/speech/speak_links.dart';
import 'package:mindflow/features/speaking/presentation/widgets/phrase_practice_sheet.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Markdown whose phrases marked to be spoken open practice when tapped.
/// Without a [language] they're only emphasized.
class SpeakableMarkdown extends StatelessWidget {
  const SpeakableMarkdown({
    required this.data,
    this.language,
    this.styleSheet,
    super.key,
  });

  final String data;
  final PracticeLanguage? language;
  final MarkdownStyleSheet? styleSheet;

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: data,
      styleSheet: styleSheet,
      inlineSyntaxes: [SpeakLinkSyntax()],
      builders: {SpeakLinkSyntax.tag: SpeakPhraseBuilder(language: language)},
    );
  }
}

/// Reads `[phrase](speak:)` as a `speak` element instead of a link. Ahead of
/// the link syntax, so it never becomes one.
class SpeakLinkSyntax extends md.InlineSyntax {
  SpeakLinkSyntax() : super(speakLinkPattern.pattern, startCharacter: 0x5B);

  static const String tag = 'speak';

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    parser.addNode(md.Element.text(tag, match[1]!));
    return true;
  }
}

/// Shows each `speak` element as a [SpeakablePhrase] within its paragraph.
/// Without a [language] the phrase is only emphasized: there's no voice to
/// pick.
class SpeakPhraseBuilder extends MarkdownElementBuilder {
  SpeakPhraseBuilder({required this.language});

  final PracticeLanguage? language;

  @override
  Widget? visitElementAfterWithContext(
    BuildContext context,
    md.Element element,
    TextStyle? preferredStyle,
    TextStyle? parentStyle,
  ) {
    final String phrase = element.textContent;
    final TextStyle? style = parentStyle?.copyWith(fontWeight: .w600);
    final PracticeLanguage? language = this.language;
    // Inside a Text, so the markdown body merges it into the paragraph.
    return Text.rich(
      language == null
          ? TextSpan(text: phrase, style: style)
          : WidgetSpan(
              alignment: .middle,
              child: SpeakablePhrase(
                phrase: phrase,
                language: language,
                style: style,
              ),
            ),
    );
  }
}

/// A phrase in the language being practiced: tapping it opens the practice
/// sheet, which reads it aloud and listens to the learner say it.
class SpeakablePhrase extends StatelessWidget {
  const SpeakablePhrase({
    required this.phrase,
    required this.language,
    this.style,
    super.key,
  });

  final String phrase;
  final PracticeLanguage language;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    // Its own node: inside a paragraph it would merge into the text around
    // it, making the whole paragraph the button.
    return Semantics(
      container: true,
      button: true,
      label: context.l10n.speakPhrase(phrase),
      excludeSemantics: true,
      child: Material(
        color: colors.interactiveSecondary.withValues(alpha: 0.5),
        borderRadius: const .all(.circular(AppSpacing.sm)),
        child: InkWell(
          borderRadius: const .all(.circular(AppSpacing.sm)),
          onTap: () => unawaited(
            showPhrasePracticeSheet(
              context,
              phrase: phrase,
              language: language,
            ),
          ),
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                Icon(
                  AppIcons.volumeUp,
                  size: (style?.fontSize ?? 16) * 1.1,
                  color: colors.textBrand,
                ),
                const Gap(AppSpacing.sm),
                Flexible(
                  child: Text(
                    phrase,
                    style: style?.copyWith(color: colors.textBrand),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

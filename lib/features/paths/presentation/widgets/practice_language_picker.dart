import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/l10n/l10n.dart';

/// What the picker chose: a language, or `null` to turn speaking practice
/// off.
typedef PracticeLanguageChoice = ({PracticeLanguage? language});

/// Picks the language a path practices speaking in a bottom sheet; `null`
/// when dismissed. Without [canTurnOff], there's no option for none; [title]
/// and [message] replace the path's wording.
Future<PracticeLanguageChoice?> showPracticeLanguagePicker(
  BuildContext context, {
  required PracticeLanguage? selected,
  bool canTurnOff = true,
  String? title,
  String? message,
}) {
  return showModalBottomSheet<PracticeLanguageChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) {
      final AppLocalizations l10n = context.l10n;

      Widget option(String title, PracticeLanguage? language) {
        final isSelected = language == selected;
        return ListTile(
          title: Text(title),
          selected: isSelected,
          trailing: isSelected ? const Icon(AppIcons.check) : null,
          onTap: () => Navigator.of(context).pop((language: language)),
        );
      }

      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.75,
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.xl),
                child: PageHeading(
                  title: title ?? l10n.speakingPracticeTitle,
                  message: message ?? l10n.speakingPracticeMessage,
                ),
              ),
              const Gap(AppSpacing.md),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    if (canTurnOff) option(l10n.speakingPracticeOff, null),
                    for (final PracticeLanguage language
                        in PracticeLanguage.values)
                      option(language.nativeName, language),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

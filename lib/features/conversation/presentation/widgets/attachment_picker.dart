import 'dart:developer';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/l10n/l10n.dart';

enum _Source { camera, photos, pdf }

/// The paperclip next to a question field: picks a photo or a PDF.
class AttachButton extends StatelessWidget {
  const AttachButton({required this.onPicked, this.enabled = true, super.key});

  final ValueChanged<Attachment> onPicked;
  final bool enabled;

  Future<void> _pick(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final Attachment? attachment = await pickAttachment(context);
    if (attachment != null) onPicked(attachment);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.attachTooltip,
      onPressed: enabled ? () => _pick(context) : null,
      icon: const Icon(AppIcons.attachFile),
    );
  }
}

/// Asks what to attach, then reads it; `null` when the learner backs out.
/// A file that can't be read or is too large is explained in a snackbar.
Future<Attachment?> pickAttachment(BuildContext context) async {
  final picker = ImagePicker();
  final String language = Localizations.localeOf(context).toLanguageTag();
  final _Source? source = await showModalBottomSheet<_Source>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) {
      final AppLocalizations l10n = context.l10n;
      Widget option(IconData icon, String title, _Source source) => ListTile(
        leading: Icon(icon),
        title: Text(title),
        onTap: () => Navigator.of(context).pop(source),
      );
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.none,
                  AppSpacing.xl,
                  AppSpacing.md,
                ),
                child: PageHeading(
                  title: l10n.attachTitle,
                  message: l10n.attachMessage,
                ),
              ),
              // Desktops have no camera to offer.
              if (picker.supportsImageSource(ImageSource.camera))
                option(AppIcons.photoCamera, l10n.attachCamera, .camera),
              option(AppIcons.photoLibrary, l10n.attachPhoto, .photos),
              option(AppIcons.pictureAsPdf, l10n.attachPdf, .pdf),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      );
    },
  );
  if (source == null) return null;

  try {
    final Attachment? attachment = switch (source) {
      .camera => await _pickImage(picker, ImageSource.camera, language),
      .photos => await _pickImage(picker, ImageSource.gallery, language),
      .pdf => await _pickPdf(language),
    };
    if (attachment != null && attachment.bytes.length > Attachment.maxBytes) {
      if (context.mounted) _explain(context, context.l10n.attachTooLarge);
      return null;
    }
    return attachment;
  } on Exception catch (e, st) {
    // Camera access refused, or a file that couldn't be read.
    log("Couldn't attach the file", error: e, stackTrace: st, name: 'Attach');
    if (context.mounted) _explain(context, context.l10n.attachError);
    return null;
  }
}

void _explain(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

Future<Attachment?> _pickImage(
  ImagePicker picker,
  ImageSource source,
  String language,
) async {
  // Plenty to read a page from, and a fraction of a camera photo's size.
  final XFile? file = await picker.pickImage(
    source: source,
    maxWidth: 1600,
    maxHeight: 1600,
    imageQuality: 85,
  );
  if (file == null) return null;
  final String path = file.path.toLowerCase();
  return Attachment(
    bytes: await file.readAsBytes(),
    mimeType:
        file.mimeType ??
        switch (path) {
          _ when path.endsWith('.png') => 'image/png',
          _ when path.endsWith('.webp') => 'image/webp',
          _ when path.endsWith('.heic') => 'image/heic',
          _ => 'image/jpeg',
        },
    name: file.name,
    language: language,
  );
}

Future<Attachment?> _pickPdf(String language) async {
  final XFile? file = await openFile(
    acceptedTypeGroups: const [
      XTypeGroup(
        label: 'PDF',
        extensions: ['pdf'],
        mimeTypes: [Attachment.pdfType],
        uniformTypeIdentifiers: ['com.adobe.pdf'],
      ),
    ],
  );
  if (file == null) return null;
  return Attachment(
    bytes: await file.readAsBytes(),
    mimeType: Attachment.pdfType,
    name: file.name,
    language: language,
  );
}

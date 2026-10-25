import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'attachment.freezed.dart';

/// A photo or PDF sent with a question. It goes to the model with that
/// question only and isn't stored: the answer is what's kept.
@freezed
abstract class Attachment with _$Attachment {
  const factory Attachment({
    required Uint8List bytes,

    /// Such as `image/jpeg` or `application/pdf`.
    required String mimeType,

    /// The file's name, shown for a document.
    required String name,

    /// The app's language (a BCP 47 tag), to name the subject in when
    /// nothing was typed with it.
    required String language,
  }) = _Attachment;

  const Attachment._();

  /// The largest file sent: past it, a request gets slow and costly.
  static const int maxBytes = 10 * 1024 * 1024;

  static const String pdfType = 'application/pdf';

  bool get isImage => mimeType.startsWith('image/');
}

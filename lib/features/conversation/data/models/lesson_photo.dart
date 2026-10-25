import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_photo.freezed.dart';

/// A photo a lesson is about: a page, a diagram, something seen. It's sent
/// with the lesson's first answer and not kept.
@freezed
abstract class LessonPhoto with _$LessonPhoto {
  const factory LessonPhoto({
    required Uint8List bytes,

    /// Such as `image/jpeg`.
    required String mimeType,

    /// The app's language (a BCP 47 tag), to name the photo's subject in
    /// when nothing was typed.
    required String describeIn,
  }) = _LessonPhoto;
}

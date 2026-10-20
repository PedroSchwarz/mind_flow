part of 'topic_editor_cubit.dart';

enum TopicEditorError { nameTaken, saveFailed }

/// What the editor did, once it's done.
enum TopicEditorOutcome { created, updated, deleted }

@freezed
abstract class TopicEditorState with _$TopicEditorState {
  const factory TopicEditorState({
    required String name,
    required TopicColor color,
    required TopicIcon icon,

    /// The topic being changed; `null` while making a new one.
    CustomTopic? editing,
    @Default(false) bool isSaving,
    TopicEditorError? error,
    TopicEditorOutcome? outcome,

    /// The topic as saved: the new one, or the changed one.
    CustomTopic? saved,
  }) = _TopicEditorState;

  const TopicEditorState._();

  bool get isNew => editing == null;

  bool get canSave => name.trim().isNotEmpty && !isSaving;
}

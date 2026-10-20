import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';

part 'topic_editor_cubit.freezed.dart';
part 'topic_editor_state.dart';

/// Makes a topic, or changes or deletes one the learner made.
class TopicEditorCubit extends Cubit<TopicEditorState> {
  TopicEditorCubit({
    required TopicRepository topicRepository,
    CustomTopic? topic,
  }) : _topicRepository = topicRepository,
       super(switch (topic) {
         final CustomTopic topic => TopicEditorState(
           name: topic.name,
           color: topic.color,
           icon: topic.icon,
           editing: topic,
         ),
         null => TopicEditorState(
           name: '',
           color: _freshColor(topicRepository),
           icon: TopicIcon.values.first,
         ),
       });

  final TopicRepository _topicRepository;

  void nameChanged(String name) {
    emit(state.copyWith(name: name, error: null));
  }

  void colorSelected(TopicColor color) => emit(state.copyWith(color: color));

  void iconSelected(TopicIcon icon) => emit(state.copyWith(icon: icon));

  /// Stores the topic. [takenNames] are the other topics' names as shown,
  /// built-in ones included; one of them can't be used again.
  /// [languageCode] is the language its starter questions are written in.
  Future<void> save({
    required Set<String> takenNames,
    required String languageCode,
  }) async {
    if (!state.canSave) return;
    final String key = _key(state.name);
    final String? current = state.editing?.name;
    if (takenNames.any((name) => _key(name) == key && name != current)) {
      emit(state.copyWith(error: .nameTaken));
      return;
    }

    emit(state.copyWith(isSaving: true, error: null));
    try {
      final CustomTopic saved = switch (state.editing) {
        final CustomTopic topic => await _topicRepository.update(
          topic.copyWith(
            name: state.name,
            color: state.color,
            icon: state.icon,
          ),
          languageCode: languageCode,
        ),
        null => await _topicRepository.create(
          name: state.name,
          color: state.color,
          icon: state.icon,
          languageCode: languageCode,
        ),
      };
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          saved: saved,
          outcome: state.isNew ? .created : .updated,
        ),
      );
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, error: .saveFailed));
    }
  }

  Future<void> delete() async {
    final CustomTopic? topic = state.editing;
    if (topic == null || state.isSaving) return;

    emit(state.copyWith(isSaving: true, error: null));
    try {
      await _topicRepository.delete(topic.interest);
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, outcome: .deleted));
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, error: .saveFailed));
    }
  }

  static String _key(String name) =>
      name.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

  /// The first color no custom topic has yet, so a new one stands out.
  static TopicColor _freshColor(TopicRepository repository) {
    final Set<TopicColor> used = {
      for (final CustomTopic topic in repository.current.custom) topic.color,
    };
    return TopicColor.values.firstWhere(
      (color) => !used.contains(color),
      orElse: () => TopicColor.values.first,
    );
  }
}

import 'dart:async';
import 'dart:developer';

import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/stores/topics_store.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:rxdart/rxdart.dart';
import 'package:schemantic/schemantic.dart';
import 'package:uuid/uuid.dart';

/// The learner's own topics, kept on the device and exposed with the
/// built-in ones as a [TopicCatalog].
class TopicRepository {
  TopicRepository({
    required TopicsStore store,
    required UserRepository userRepository,
    required Genkit genkit,
    required String model,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
  }) : _store = store,
       _userRepository = userRepository,
       _genkit = genkit,
       _model = model,
       _uuid = uuid,
       _clock = clock ?? DateTime.now;

  /// How many topics a learner can make.
  static const int maxCustom = 12;
  static const int maxNameLength = 24;
  static const int starterCount = 2;

  final TopicsStore _store;
  final UserRepository _userRepository;
  final Genkit _genkit;
  final String _model;
  final Uuid _uuid;
  final DateTime Function() _clock;

  final BehaviorSubject<TopicCatalog> _catalog = BehaviorSubject.seeded(
    const TopicCatalog(),
  );
  StreamSubscription<List<CustomTopic>>? _subscription;

  /// The catalog right away, and again after every change.
  ValueStream<TopicCatalog> get catalog => _catalog.stream;

  TopicCatalog get current => _catalog.value;

  bool get canCreate => current.custom.length < maxCustom;

  /// Starts following the stored topics; completes once they're read.
  Future<void> load() {
    if (_subscription != null) return Future.value();
    final loaded = Completer<void>();
    _subscription = _store.watchAll().listen(
      (topics) {
        if (!_catalog.isClosed) _catalog.add(TopicCatalog(topics));
        if (!loaded.isCompleted) loaded.complete();
      },
      onError: (Object e, StackTrace st) {
        log(
          'Could not read custom topics',
          error: e,
          stackTrace: st,
          name: 'TopicRepository',
        );
        if (!loaded.isCompleted) loaded.complete();
      },
    );
    return loaded.future;
  }

  /// Stores a new topic and returns it. Its starter questions are written
  /// in the background, in [languageCode], and show up once they're ready.
  Future<CustomTopic> create({
    required String name,
    required TopicColor color,
    required TopicIcon icon,
    required String languageCode,
  }) async {
    if (!canCreate) {
      throw StateError('There are already $maxCustom custom topics.');
    }
    final topic = CustomTopic(
      id: _uuid.v4(),
      name: _clean(name),
      color: color,
      icon: icon,
      createdAt: _clock(),
    );
    await _store.insert(topic);
    unawaited(_writeStarters(topic, languageCode));
    return topic;
  }

  /// Changes [topic]'s name, color and icon. A new name gets new starter
  /// questions, since the old ones were about the old name.
  Future<CustomTopic> update(
    CustomTopic topic, {
    required String languageCode,
  }) async {
    final CustomTopic? stored = current.customOf(topic.interest);
    final String name = _clean(topic.name);
    final bool renamed = stored == null || stored.name != name;
    final CustomTopic updated = topic.copyWith(
      name: name,
      starters: renamed ? const [] : topic.starters,
    );
    await _store.update(updated);
    if (renamed) unawaited(_writeStarters(updated, languageCode));
    return updated;
  }

  /// Deletes [interest]'s topic. Its conversations, cards and paths stay,
  /// about no topic in particular, and the learner no longer follows it.
  Future<void> delete(UserInterest interest) async {
    await _store.delete(interest.id);
    final User? user = _userRepository.currentUser;
    if (user != null && user.interests.contains(interest)) {
      await _userRepository.update(
        interests: user.interests.difference({interest}),
      );
    }
  }

  /// Deletes every custom topic.
  Future<void> clear() => _store.clear();

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _catalog.close();
  }

  static String _clean(String name) =>
      name.trim().replaceAll(RegExp(r'\s+'), ' ');

  Future<void> _writeStarters(CustomTopic topic, String languageCode) async {
    try {
      final GenerateResponseHelper<List<String>> response =
          await guardModelCall(
            () => _genkit.generate(
              model: googleAI.gemini(_model),
              system: _startersPrompt(languageCode),
              prompt: topic.name,
              outputSchema: _startersSchema,
              outputConstrained: true,
              use: [retry(maxRetries: 2)],
            ),
          );
      final List<String> starters = [
        for (final String question in response.output ?? const <String>[])
          if (question.trim().isNotEmpty) question.trim(),
      ].take(starterCount).toList();
      if (starters.isEmpty) return;
      // Not when it was renamed or deleted meanwhile.
      await _store.updateStarters(
        topic.id,
        name: topic.name,
        starters: starters,
      );
    } on Object catch (e, st) {
      // Home just has no starters for it.
      log(
        'Could not write starter questions for ${topic.id}',
        error: e,
        stackTrace: st,
        name: 'TopicRepository',
      );
    }
  }

  static String _startersPrompt(String languageCode) =>
      'You suggest first questions for a learning app. The learner gives '
      'a topic they are interested in. Write $starterCount questions about '
      'it that make a good first lesson: concrete, curious, each under 60 '
      'characters, written as the learner would ask them. Write them in '
      'the language whose code is "$languageCode".';

  static final SchemanticType<List<String>> _startersSchema =
      SchemanticType.from(
        jsonSchema: {
          'type': 'object',
          'properties': {
            'questions': {
              'type': 'array',
              'items': {'type': 'string'},
            },
          },
          'required': ['questions'],
        },
        parse: (json) =>
            ((json as Map<String, dynamic>)['questions'] as List<dynamic>)
                .cast<String>(),
      );
}

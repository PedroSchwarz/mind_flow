// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ConversationEntriesTable extends ConversationEntries
    with TableInfo<$ConversationEntriesTable, ConversationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConversationEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserInterest?, String> interest =
      GeneratedColumn<String>(
        'interest',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<UserInterest?>(
        $ConversationEntriesTable.$converterinterestn,
      );
  static const VerificationMeta _questionMeta = const VerificationMeta(
    'question',
  );
  @override
  late final GeneratedColumn<String> question = GeneratedColumn<String>(
    'question',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answerMeta = const VerificationMeta('answer');
  @override
  late final GeneratedColumn<String> answer = GeneratedColumn<String>(
    'answer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LearningLevel?, String> level =
      GeneratedColumn<String>(
        'level',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LearningLevel?>(
        $ConversationEntriesTable.$converterleveln,
      );
  @override
  late final GeneratedColumnWithTypeConverter<AnswerInsights?, String>
  insights =
      GeneratedColumn<String>(
        'insights',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<AnswerInsights?>(
        $ConversationEntriesTable.$converterinsightsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<PracticeLanguage?, String>
  practiceLanguage =
      GeneratedColumn<String>(
        'practice_language',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<PracticeLanguage?>(
        $ConversationEntriesTable.$converterpracticeLanguagen,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    interest,
    question,
    answer,
    createdAt,
    level,
    insights,
    practiceLanguage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversation_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConversationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('question')) {
      context.handle(
        _questionMeta,
        question.isAcceptableOrUnknown(data['question']!, _questionMeta),
      );
    } else if (isInserting) {
      context.missing(_questionMeta);
    }
    if (data.containsKey('answer')) {
      context.handle(
        _answerMeta,
        answer.isAcceptableOrUnknown(data['answer']!, _answerMeta),
      );
    } else if (isInserting) {
      context.missing(_answerMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConversationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConversationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      interest: $ConversationEntriesTable.$converterinterestn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}interest'],
        ),
      ),
      question: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question'],
      )!,
      answer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      level: $ConversationEntriesTable.$converterleveln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}level'],
        ),
      ),
      insights: $ConversationEntriesTable.$converterinsightsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}insights'],
        ),
      ),
      practiceLanguage: $ConversationEntriesTable.$converterpracticeLanguagen
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}practice_language'],
            ),
          ),
    );
  }

  @override
  $ConversationEntriesTable createAlias(String alias) {
    return $ConversationEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<UserInterest, String> $converterinterest =
      const UserInterestConverter();
  static TypeConverter<UserInterest?, String?> $converterinterestn =
      NullAwareTypeConverter.wrap($converterinterest);
  static JsonTypeConverter2<LearningLevel, String, String> $converterlevel =
      const EnumNameConverter<LearningLevel>(LearningLevel.values);
  static JsonTypeConverter2<LearningLevel?, String?, String?> $converterleveln =
      JsonTypeConverter2.asNullable($converterlevel);
  static TypeConverter<AnswerInsights, String> $converterinsights =
      const AnswerInsightsConverter();
  static TypeConverter<AnswerInsights?, String?> $converterinsightsn =
      NullAwareTypeConverter.wrap($converterinsights);
  static JsonTypeConverter2<PracticeLanguage, String, String>
  $converterpracticeLanguage = const EnumNameConverter<PracticeLanguage>(
    PracticeLanguage.values,
  );
  static JsonTypeConverter2<PracticeLanguage?, String?, String?>
  $converterpracticeLanguagen = JsonTypeConverter2.asNullable(
    $converterpracticeLanguage,
  );
}

class ConversationRow extends DataClass implements Insertable<ConversationRow> {
  final String id;

  /// `null` when the question was asked without an interest selected.
  final UserInterest? interest;
  final String question;
  final String answer;
  final DateTime createdAt;

  /// Set for lessons; `null` for quick questions.
  final LearningLevel? level;

  /// Study notes for [answer], added after it's saved.
  final AnswerInsights? insights;

  /// For lessons practicing a language: the one its marked phrases are in.
  final PracticeLanguage? practiceLanguage;
  const ConversationRow({
    required this.id,
    this.interest,
    required this.question,
    required this.answer,
    required this.createdAt,
    this.level,
    this.insights,
    this.practiceLanguage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || interest != null) {
      map['interest'] = Variable<String>(
        $ConversationEntriesTable.$converterinterestn.toSql(interest),
      );
    }
    map['question'] = Variable<String>(question);
    map['answer'] = Variable<String>(answer);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<String>(
        $ConversationEntriesTable.$converterleveln.toSql(level),
      );
    }
    if (!nullToAbsent || insights != null) {
      map['insights'] = Variable<String>(
        $ConversationEntriesTable.$converterinsightsn.toSql(insights),
      );
    }
    if (!nullToAbsent || practiceLanguage != null) {
      map['practice_language'] = Variable<String>(
        $ConversationEntriesTable.$converterpracticeLanguagen.toSql(
          practiceLanguage,
        ),
      );
    }
    return map;
  }

  ConversationEntriesCompanion toCompanion(bool nullToAbsent) {
    return ConversationEntriesCompanion(
      id: Value(id),
      interest: interest == null && nullToAbsent
          ? const Value.absent()
          : Value(interest),
      question: Value(question),
      answer: Value(answer),
      createdAt: Value(createdAt),
      level: level == null && nullToAbsent
          ? const Value.absent()
          : Value(level),
      insights: insights == null && nullToAbsent
          ? const Value.absent()
          : Value(insights),
      practiceLanguage: practiceLanguage == null && nullToAbsent
          ? const Value.absent()
          : Value(practiceLanguage),
    );
  }

  factory ConversationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConversationRow(
      id: serializer.fromJson<String>(json['id']),
      interest: serializer.fromJson<UserInterest?>(json['interest']),
      question: serializer.fromJson<String>(json['question']),
      answer: serializer.fromJson<String>(json['answer']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      level: $ConversationEntriesTable.$converterleveln.fromJson(
        serializer.fromJson<String?>(json['level']),
      ),
      insights: serializer.fromJson<AnswerInsights?>(json['insights']),
      practiceLanguage: $ConversationEntriesTable.$converterpracticeLanguagen
          .fromJson(serializer.fromJson<String?>(json['practiceLanguage'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'interest': serializer.toJson<UserInterest?>(interest),
      'question': serializer.toJson<String>(question),
      'answer': serializer.toJson<String>(answer),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'level': serializer.toJson<String?>(
        $ConversationEntriesTable.$converterleveln.toJson(level),
      ),
      'insights': serializer.toJson<AnswerInsights?>(insights),
      'practiceLanguage': serializer.toJson<String?>(
        $ConversationEntriesTable.$converterpracticeLanguagen.toJson(
          practiceLanguage,
        ),
      ),
    };
  }

  ConversationRow copyWith({
    String? id,
    Value<UserInterest?> interest = const Value.absent(),
    String? question,
    String? answer,
    DateTime? createdAt,
    Value<LearningLevel?> level = const Value.absent(),
    Value<AnswerInsights?> insights = const Value.absent(),
    Value<PracticeLanguage?> practiceLanguage = const Value.absent(),
  }) => ConversationRow(
    id: id ?? this.id,
    interest: interest.present ? interest.value : this.interest,
    question: question ?? this.question,
    answer: answer ?? this.answer,
    createdAt: createdAt ?? this.createdAt,
    level: level.present ? level.value : this.level,
    insights: insights.present ? insights.value : this.insights,
    practiceLanguage: practiceLanguage.present
        ? practiceLanguage.value
        : this.practiceLanguage,
  );
  ConversationRow copyWithCompanion(ConversationEntriesCompanion data) {
    return ConversationRow(
      id: data.id.present ? data.id.value : this.id,
      interest: data.interest.present ? data.interest.value : this.interest,
      question: data.question.present ? data.question.value : this.question,
      answer: data.answer.present ? data.answer.value : this.answer,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      level: data.level.present ? data.level.value : this.level,
      insights: data.insights.present ? data.insights.value : this.insights,
      practiceLanguage: data.practiceLanguage.present
          ? data.practiceLanguage.value
          : this.practiceLanguage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConversationRow(')
          ..write('id: $id, ')
          ..write('interest: $interest, ')
          ..write('question: $question, ')
          ..write('answer: $answer, ')
          ..write('createdAt: $createdAt, ')
          ..write('level: $level, ')
          ..write('insights: $insights, ')
          ..write('practiceLanguage: $practiceLanguage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    interest,
    question,
    answer,
    createdAt,
    level,
    insights,
    practiceLanguage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConversationRow &&
          other.id == this.id &&
          other.interest == this.interest &&
          other.question == this.question &&
          other.answer == this.answer &&
          other.createdAt == this.createdAt &&
          other.level == this.level &&
          other.insights == this.insights &&
          other.practiceLanguage == this.practiceLanguage);
}

class ConversationEntriesCompanion extends UpdateCompanion<ConversationRow> {
  final Value<String> id;
  final Value<UserInterest?> interest;
  final Value<String> question;
  final Value<String> answer;
  final Value<DateTime> createdAt;
  final Value<LearningLevel?> level;
  final Value<AnswerInsights?> insights;
  final Value<PracticeLanguage?> practiceLanguage;
  final Value<int> rowid;
  const ConversationEntriesCompanion({
    this.id = const Value.absent(),
    this.interest = const Value.absent(),
    this.question = const Value.absent(),
    this.answer = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.level = const Value.absent(),
    this.insights = const Value.absent(),
    this.practiceLanguage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConversationEntriesCompanion.insert({
    required String id,
    this.interest = const Value.absent(),
    required String question,
    required String answer,
    required DateTime createdAt,
    this.level = const Value.absent(),
    this.insights = const Value.absent(),
    this.practiceLanguage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       question = Value(question),
       answer = Value(answer),
       createdAt = Value(createdAt);
  static Insertable<ConversationRow> custom({
    Expression<String>? id,
    Expression<String>? interest,
    Expression<String>? question,
    Expression<String>? answer,
    Expression<DateTime>? createdAt,
    Expression<String>? level,
    Expression<String>? insights,
    Expression<String>? practiceLanguage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (interest != null) 'interest': interest,
      if (question != null) 'question': question,
      if (answer != null) 'answer': answer,
      if (createdAt != null) 'created_at': createdAt,
      if (level != null) 'level': level,
      if (insights != null) 'insights': insights,
      if (practiceLanguage != null) 'practice_language': practiceLanguage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConversationEntriesCompanion copyWith({
    Value<String>? id,
    Value<UserInterest?>? interest,
    Value<String>? question,
    Value<String>? answer,
    Value<DateTime>? createdAt,
    Value<LearningLevel?>? level,
    Value<AnswerInsights?>? insights,
    Value<PracticeLanguage?>? practiceLanguage,
    Value<int>? rowid,
  }) {
    return ConversationEntriesCompanion(
      id: id ?? this.id,
      interest: interest ?? this.interest,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      createdAt: createdAt ?? this.createdAt,
      level: level ?? this.level,
      insights: insights ?? this.insights,
      practiceLanguage: practiceLanguage ?? this.practiceLanguage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (interest.present) {
      map['interest'] = Variable<String>(
        $ConversationEntriesTable.$converterinterestn.toSql(interest.value),
      );
    }
    if (question.present) {
      map['question'] = Variable<String>(question.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(
        $ConversationEntriesTable.$converterleveln.toSql(level.value),
      );
    }
    if (insights.present) {
      map['insights'] = Variable<String>(
        $ConversationEntriesTable.$converterinsightsn.toSql(insights.value),
      );
    }
    if (practiceLanguage.present) {
      map['practice_language'] = Variable<String>(
        $ConversationEntriesTable.$converterpracticeLanguagen.toSql(
          practiceLanguage.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversationEntriesCompanion(')
          ..write('id: $id, ')
          ..write('interest: $interest, ')
          ..write('question: $question, ')
          ..write('answer: $answer, ')
          ..write('createdAt: $createdAt, ')
          ..write('level: $level, ')
          ..write('insights: $insights, ')
          ..write('practiceLanguage: $practiceLanguage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConversationMessagesTable extends ConversationMessages
    with TableInfo<$ConversationMessagesTable, MessageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConversationMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
    'conversation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conversation_entries (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MessageRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MessageRole>($ConversationMessagesTable.$converterrole);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AnswerInsights?, String>
  insights =
      GeneratedColumn<String>(
        'insights',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<AnswerInsights?>(
        $ConversationMessagesTable.$converterinsightsn,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conversationId,
    role,
    body,
    createdAt,
    insights,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversation_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conversation_id'],
      )!,
      role: $ConversationMessagesTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      insights: $ConversationMessagesTable.$converterinsightsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}insights'],
        ),
      ),
    );
  }

  @override
  $ConversationMessagesTable createAlias(String alias) {
    return $ConversationMessagesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MessageRole, String, String> $converterrole =
      const EnumNameConverter<MessageRole>(MessageRole.values);
  static TypeConverter<AnswerInsights, String> $converterinsights =
      const AnswerInsightsConverter();
  static TypeConverter<AnswerInsights?, String?> $converterinsightsn =
      NullAwareTypeConverter.wrap($converterinsights);
}

class MessageRow extends DataClass implements Insertable<MessageRow> {
  final String id;
  final String conversationId;
  final MessageRole role;
  final String body;
  final DateTime createdAt;

  /// Study notes for an answer (model messages only), added after it's
  /// stored.
  final AnswerInsights? insights;
  const MessageRow({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.body,
    required this.createdAt,
    this.insights,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['conversation_id'] = Variable<String>(conversationId);
    {
      map['role'] = Variable<String>(
        $ConversationMessagesTable.$converterrole.toSql(role),
      );
    }
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || insights != null) {
      map['insights'] = Variable<String>(
        $ConversationMessagesTable.$converterinsightsn.toSql(insights),
      );
    }
    return map;
  }

  ConversationMessagesCompanion toCompanion(bool nullToAbsent) {
    return ConversationMessagesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      role: Value(role),
      body: Value(body),
      createdAt: Value(createdAt),
      insights: insights == null && nullToAbsent
          ? const Value.absent()
          : Value(insights),
    );
  }

  factory MessageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageRow(
      id: serializer.fromJson<String>(json['id']),
      conversationId: serializer.fromJson<String>(json['conversationId']),
      role: $ConversationMessagesTable.$converterrole.fromJson(
        serializer.fromJson<String>(json['role']),
      ),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      insights: serializer.fromJson<AnswerInsights?>(json['insights']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'conversationId': serializer.toJson<String>(conversationId),
      'role': serializer.toJson<String>(
        $ConversationMessagesTable.$converterrole.toJson(role),
      ),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'insights': serializer.toJson<AnswerInsights?>(insights),
    };
  }

  MessageRow copyWith({
    String? id,
    String? conversationId,
    MessageRole? role,
    String? body,
    DateTime? createdAt,
    Value<AnswerInsights?> insights = const Value.absent(),
  }) => MessageRow(
    id: id ?? this.id,
    conversationId: conversationId ?? this.conversationId,
    role: role ?? this.role,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
    insights: insights.present ? insights.value : this.insights,
  );
  MessageRow copyWithCompanion(ConversationMessagesCompanion data) {
    return MessageRow(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      role: data.role.present ? data.role.value : this.role,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      insights: data.insights.present ? data.insights.value : this.insights,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageRow(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('role: $role, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('insights: $insights')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, conversationId, role, body, createdAt, insights);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageRow &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.role == this.role &&
          other.body == this.body &&
          other.createdAt == this.createdAt &&
          other.insights == this.insights);
}

class ConversationMessagesCompanion extends UpdateCompanion<MessageRow> {
  final Value<String> id;
  final Value<String> conversationId;
  final Value<MessageRole> role;
  final Value<String> body;
  final Value<DateTime> createdAt;
  final Value<AnswerInsights?> insights;
  final Value<int> rowid;
  const ConversationMessagesCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.role = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.insights = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConversationMessagesCompanion.insert({
    required String id,
    required String conversationId,
    required MessageRole role,
    required String body,
    required DateTime createdAt,
    this.insights = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       conversationId = Value(conversationId),
       role = Value(role),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<MessageRow> custom({
    Expression<String>? id,
    Expression<String>? conversationId,
    Expression<String>? role,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
    Expression<String>? insights,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (role != null) 'role': role,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
      if (insights != null) 'insights': insights,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConversationMessagesCompanion copyWith({
    Value<String>? id,
    Value<String>? conversationId,
    Value<MessageRole>? role,
    Value<String>? body,
    Value<DateTime>? createdAt,
    Value<AnswerInsights?>? insights,
    Value<int>? rowid,
  }) {
    return ConversationMessagesCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      role: role ?? this.role,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      insights: insights ?? this.insights,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $ConversationMessagesTable.$converterrole.toSql(role.value),
      );
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (insights.present) {
      map['insights'] = Variable<String>(
        $ConversationMessagesTable.$converterinsightsn.toSql(insights.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversationMessagesCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('role: $role, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('insights: $insights, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QuizResultsTable extends QuizResults
    with TableInfo<$QuizResultsTable, QuizResultRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
    'conversation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conversation_entries (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserInterest?, String> interest =
      GeneratedColumn<String>(
        'interest',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<UserInterest?>($QuizResultsTable.$converterinterestn);
  @override
  late final GeneratedColumnWithTypeConverter<LearningLevel?, String> level =
      GeneratedColumn<String>(
        'level',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LearningLevel?>($QuizResultsTable.$converterleveln);
  static const VerificationMeta _correctCountMeta = const VerificationMeta(
    'correctCount',
  );
  @override
  late final GeneratedColumn<int> correctCount = GeneratedColumn<int>(
    'correct_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionCountMeta = const VerificationMeta(
    'questionCount',
  );
  @override
  late final GeneratedColumn<int> questionCount = GeneratedColumn<int>(
    'question_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conversationId,
    interest,
    level,
    correctCount,
    questionCount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuizResultRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    }
    if (data.containsKey('correct_count')) {
      context.handle(
        _correctCountMeta,
        correctCount.isAcceptableOrUnknown(
          data['correct_count']!,
          _correctCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctCountMeta);
    }
    if (data.containsKey('question_count')) {
      context.handle(
        _questionCountMeta,
        questionCount.isAcceptableOrUnknown(
          data['question_count']!,
          _questionCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionCountMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuizResultRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuizResultRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conversation_id'],
      ),
      interest: $QuizResultsTable.$converterinterestn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}interest'],
        ),
      ),
      level: $QuizResultsTable.$converterleveln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}level'],
        ),
      ),
      correctCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_count'],
      )!,
      questionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}question_count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $QuizResultsTable createAlias(String alias) {
    return $QuizResultsTable(attachedDatabase, alias);
  }

  static TypeConverter<UserInterest, String> $converterinterest =
      const UserInterestConverter();
  static TypeConverter<UserInterest?, String?> $converterinterestn =
      NullAwareTypeConverter.wrap($converterinterest);
  static JsonTypeConverter2<LearningLevel, String, String> $converterlevel =
      const EnumNameConverter<LearningLevel>(LearningLevel.values);
  static JsonTypeConverter2<LearningLevel?, String?, String?> $converterleveln =
      JsonTypeConverter2.asNullable($converterlevel);
}

class QuizResultRow extends DataClass implements Insertable<QuizResultRow> {
  final String id;
  final String? conversationId;
  final UserInterest? interest;

  /// The lesson's level; `null` for a quiz on a quick answer. Kept here so
  /// the level suggestion survives deleting the conversation.
  final LearningLevel? level;
  final int correctCount;
  final int questionCount;
  final DateTime createdAt;
  const QuizResultRow({
    required this.id,
    this.conversationId,
    this.interest,
    this.level,
    required this.correctCount,
    required this.questionCount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || conversationId != null) {
      map['conversation_id'] = Variable<String>(conversationId);
    }
    if (!nullToAbsent || interest != null) {
      map['interest'] = Variable<String>(
        $QuizResultsTable.$converterinterestn.toSql(interest),
      );
    }
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<String>(
        $QuizResultsTable.$converterleveln.toSql(level),
      );
    }
    map['correct_count'] = Variable<int>(correctCount);
    map['question_count'] = Variable<int>(questionCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  QuizResultsCompanion toCompanion(bool nullToAbsent) {
    return QuizResultsCompanion(
      id: Value(id),
      conversationId: conversationId == null && nullToAbsent
          ? const Value.absent()
          : Value(conversationId),
      interest: interest == null && nullToAbsent
          ? const Value.absent()
          : Value(interest),
      level: level == null && nullToAbsent
          ? const Value.absent()
          : Value(level),
      correctCount: Value(correctCount),
      questionCount: Value(questionCount),
      createdAt: Value(createdAt),
    );
  }

  factory QuizResultRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuizResultRow(
      id: serializer.fromJson<String>(json['id']),
      conversationId: serializer.fromJson<String?>(json['conversationId']),
      interest: serializer.fromJson<UserInterest?>(json['interest']),
      level: $QuizResultsTable.$converterleveln.fromJson(
        serializer.fromJson<String?>(json['level']),
      ),
      correctCount: serializer.fromJson<int>(json['correctCount']),
      questionCount: serializer.fromJson<int>(json['questionCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'conversationId': serializer.toJson<String?>(conversationId),
      'interest': serializer.toJson<UserInterest?>(interest),
      'level': serializer.toJson<String?>(
        $QuizResultsTable.$converterleveln.toJson(level),
      ),
      'correctCount': serializer.toJson<int>(correctCount),
      'questionCount': serializer.toJson<int>(questionCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  QuizResultRow copyWith({
    String? id,
    Value<String?> conversationId = const Value.absent(),
    Value<UserInterest?> interest = const Value.absent(),
    Value<LearningLevel?> level = const Value.absent(),
    int? correctCount,
    int? questionCount,
    DateTime? createdAt,
  }) => QuizResultRow(
    id: id ?? this.id,
    conversationId: conversationId.present
        ? conversationId.value
        : this.conversationId,
    interest: interest.present ? interest.value : this.interest,
    level: level.present ? level.value : this.level,
    correctCount: correctCount ?? this.correctCount,
    questionCount: questionCount ?? this.questionCount,
    createdAt: createdAt ?? this.createdAt,
  );
  QuizResultRow copyWithCompanion(QuizResultsCompanion data) {
    return QuizResultRow(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      interest: data.interest.present ? data.interest.value : this.interest,
      level: data.level.present ? data.level.value : this.level,
      correctCount: data.correctCount.present
          ? data.correctCount.value
          : this.correctCount,
      questionCount: data.questionCount.present
          ? data.questionCount.value
          : this.questionCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuizResultRow(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('interest: $interest, ')
          ..write('level: $level, ')
          ..write('correctCount: $correctCount, ')
          ..write('questionCount: $questionCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    conversationId,
    interest,
    level,
    correctCount,
    questionCount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuizResultRow &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.interest == this.interest &&
          other.level == this.level &&
          other.correctCount == this.correctCount &&
          other.questionCount == this.questionCount &&
          other.createdAt == this.createdAt);
}

class QuizResultsCompanion extends UpdateCompanion<QuizResultRow> {
  final Value<String> id;
  final Value<String?> conversationId;
  final Value<UserInterest?> interest;
  final Value<LearningLevel?> level;
  final Value<int> correctCount;
  final Value<int> questionCount;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const QuizResultsCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.interest = const Value.absent(),
    this.level = const Value.absent(),
    this.correctCount = const Value.absent(),
    this.questionCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuizResultsCompanion.insert({
    required String id,
    this.conversationId = const Value.absent(),
    this.interest = const Value.absent(),
    this.level = const Value.absent(),
    required int correctCount,
    required int questionCount,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       correctCount = Value(correctCount),
       questionCount = Value(questionCount),
       createdAt = Value(createdAt);
  static Insertable<QuizResultRow> custom({
    Expression<String>? id,
    Expression<String>? conversationId,
    Expression<String>? interest,
    Expression<String>? level,
    Expression<int>? correctCount,
    Expression<int>? questionCount,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (interest != null) 'interest': interest,
      if (level != null) 'level': level,
      if (correctCount != null) 'correct_count': correctCount,
      if (questionCount != null) 'question_count': questionCount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuizResultsCompanion copyWith({
    Value<String>? id,
    Value<String?>? conversationId,
    Value<UserInterest?>? interest,
    Value<LearningLevel?>? level,
    Value<int>? correctCount,
    Value<int>? questionCount,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return QuizResultsCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      interest: interest ?? this.interest,
      level: level ?? this.level,
      correctCount: correctCount ?? this.correctCount,
      questionCount: questionCount ?? this.questionCount,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (interest.present) {
      map['interest'] = Variable<String>(
        $QuizResultsTable.$converterinterestn.toSql(interest.value),
      );
    }
    if (level.present) {
      map['level'] = Variable<String>(
        $QuizResultsTable.$converterleveln.toSql(level.value),
      );
    }
    if (correctCount.present) {
      map['correct_count'] = Variable<int>(correctCount.value);
    }
    if (questionCount.present) {
      map['question_count'] = Variable<int>(questionCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizResultsCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('interest: $interest, ')
          ..write('level: $level, ')
          ..write('correctCount: $correctCount, ')
          ..write('questionCount: $questionCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewCardsTable extends ReviewCards
    with TableInfo<$ReviewCardsTable, ReviewCardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
    'conversation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conversation_entries (id) ON DELETE SET NULL',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserInterest?, String> interest =
      GeneratedColumn<String>(
        'interest',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<UserInterest?>($ReviewCardsTable.$converterinterestn);
  static const VerificationMeta _frontMeta = const VerificationMeta('front');
  @override
  late final GeneratedColumn<String> front = GeneratedColumn<String>(
    'front',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backMeta = const VerificationMeta('back');
  @override
  late final GeneratedColumn<String> back = GeneratedColumn<String>(
    'back',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReviewedAtMeta = const VerificationMeta(
    'lastReviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReviewedAt =
      GeneratedColumn<DateTime>(
        'last_reviewed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conversationId,
    interest,
    front,
    back,
    easeFactor,
    intervalDays,
    repetitions,
    dueAt,
    lastReviewedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewCardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    }
    if (data.containsKey('front')) {
      context.handle(
        _frontMeta,
        front.isAcceptableOrUnknown(data['front']!, _frontMeta),
      );
    } else if (isInserting) {
      context.missing(_frontMeta);
    }
    if (data.containsKey('back')) {
      context.handle(
        _backMeta,
        back.isAcceptableOrUnknown(data['back']!, _backMeta),
      );
    } else if (isInserting) {
      context.missing(_backMeta);
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    } else if (isInserting) {
      context.missing(_easeFactorMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalDaysMeta);
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repetitionsMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
        _lastReviewedAtMeta,
        lastReviewedAt.isAcceptableOrUnknown(
          data['last_reviewed_at']!,
          _lastReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewCardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewCardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conversation_id'],
      ),
      interest: $ReviewCardsTable.$converterinterestn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}interest'],
        ),
      ),
      front: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}front'],
      )!,
      back: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}back'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      lastReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_reviewed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReviewCardsTable createAlias(String alias) {
    return $ReviewCardsTable(attachedDatabase, alias);
  }

  static TypeConverter<UserInterest, String> $converterinterest =
      const UserInterestConverter();
  static TypeConverter<UserInterest?, String?> $converterinterestn =
      NullAwareTypeConverter.wrap($converterinterest);
}

class ReviewCardRow extends DataClass implements Insertable<ReviewCardRow> {
  final String id;
  final String? conversationId;
  final UserInterest? interest;
  final String front;
  final String back;
  final double easeFactor;
  final int intervalDays;
  final int repetitions;
  final DateTime dueAt;
  final DateTime? lastReviewedAt;
  final DateTime createdAt;
  const ReviewCardRow({
    required this.id,
    this.conversationId,
    this.interest,
    required this.front,
    required this.back,
    required this.easeFactor,
    required this.intervalDays,
    required this.repetitions,
    required this.dueAt,
    this.lastReviewedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || conversationId != null) {
      map['conversation_id'] = Variable<String>(conversationId);
    }
    if (!nullToAbsent || interest != null) {
      map['interest'] = Variable<String>(
        $ReviewCardsTable.$converterinterestn.toSql(interest),
      );
    }
    map['front'] = Variable<String>(front);
    map['back'] = Variable<String>(back);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['repetitions'] = Variable<int>(repetitions);
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReviewCardsCompanion toCompanion(bool nullToAbsent) {
    return ReviewCardsCompanion(
      id: Value(id),
      conversationId: conversationId == null && nullToAbsent
          ? const Value.absent()
          : Value(conversationId),
      interest: interest == null && nullToAbsent
          ? const Value.absent()
          : Value(interest),
      front: Value(front),
      back: Value(back),
      easeFactor: Value(easeFactor),
      intervalDays: Value(intervalDays),
      repetitions: Value(repetitions),
      dueAt: Value(dueAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      createdAt: Value(createdAt),
    );
  }

  factory ReviewCardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewCardRow(
      id: serializer.fromJson<String>(json['id']),
      conversationId: serializer.fromJson<String?>(json['conversationId']),
      interest: serializer.fromJson<UserInterest?>(json['interest']),
      front: serializer.fromJson<String>(json['front']),
      back: serializer.fromJson<String>(json['back']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      lastReviewedAt: serializer.fromJson<DateTime?>(json['lastReviewedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'conversationId': serializer.toJson<String?>(conversationId),
      'interest': serializer.toJson<UserInterest?>(interest),
      'front': serializer.toJson<String>(front),
      'back': serializer.toJson<String>(back),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'repetitions': serializer.toJson<int>(repetitions),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'lastReviewedAt': serializer.toJson<DateTime?>(lastReviewedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReviewCardRow copyWith({
    String? id,
    Value<String?> conversationId = const Value.absent(),
    Value<UserInterest?> interest = const Value.absent(),
    String? front,
    String? back,
    double? easeFactor,
    int? intervalDays,
    int? repetitions,
    DateTime? dueAt,
    Value<DateTime?> lastReviewedAt = const Value.absent(),
    DateTime? createdAt,
  }) => ReviewCardRow(
    id: id ?? this.id,
    conversationId: conversationId.present
        ? conversationId.value
        : this.conversationId,
    interest: interest.present ? interest.value : this.interest,
    front: front ?? this.front,
    back: back ?? this.back,
    easeFactor: easeFactor ?? this.easeFactor,
    intervalDays: intervalDays ?? this.intervalDays,
    repetitions: repetitions ?? this.repetitions,
    dueAt: dueAt ?? this.dueAt,
    lastReviewedAt: lastReviewedAt.present
        ? lastReviewedAt.value
        : this.lastReviewedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  ReviewCardRow copyWithCompanion(ReviewCardsCompanion data) {
    return ReviewCardRow(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      interest: data.interest.present ? data.interest.value : this.interest,
      front: data.front.present ? data.front.value : this.front,
      back: data.back.present ? data.back.value : this.back,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewCardRow(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('interest: $interest, ')
          ..write('front: $front, ')
          ..write('back: $back, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    conversationId,
    interest,
    front,
    back,
    easeFactor,
    intervalDays,
    repetitions,
    dueAt,
    lastReviewedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewCardRow &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.interest == this.interest &&
          other.front == this.front &&
          other.back == this.back &&
          other.easeFactor == this.easeFactor &&
          other.intervalDays == this.intervalDays &&
          other.repetitions == this.repetitions &&
          other.dueAt == this.dueAt &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.createdAt == this.createdAt);
}

class ReviewCardsCompanion extends UpdateCompanion<ReviewCardRow> {
  final Value<String> id;
  final Value<String?> conversationId;
  final Value<UserInterest?> interest;
  final Value<String> front;
  final Value<String> back;
  final Value<double> easeFactor;
  final Value<int> intervalDays;
  final Value<int> repetitions;
  final Value<DateTime> dueAt;
  final Value<DateTime?> lastReviewedAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ReviewCardsCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.interest = const Value.absent(),
    this.front = const Value.absent(),
    this.back = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewCardsCompanion.insert({
    required String id,
    this.conversationId = const Value.absent(),
    this.interest = const Value.absent(),
    required String front,
    required String back,
    required double easeFactor,
    required int intervalDays,
    required int repetitions,
    required DateTime dueAt,
    this.lastReviewedAt = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       front = Value(front),
       back = Value(back),
       easeFactor = Value(easeFactor),
       intervalDays = Value(intervalDays),
       repetitions = Value(repetitions),
       dueAt = Value(dueAt),
       createdAt = Value(createdAt);
  static Insertable<ReviewCardRow> custom({
    Expression<String>? id,
    Expression<String>? conversationId,
    Expression<String>? interest,
    Expression<String>? front,
    Expression<String>? back,
    Expression<double>? easeFactor,
    Expression<int>? intervalDays,
    Expression<int>? repetitions,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? lastReviewedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (interest != null) 'interest': interest,
      if (front != null) 'front': front,
      if (back != null) 'back': back,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (repetitions != null) 'repetitions': repetitions,
      if (dueAt != null) 'due_at': dueAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewCardsCompanion copyWith({
    Value<String>? id,
    Value<String?>? conversationId,
    Value<UserInterest?>? interest,
    Value<String>? front,
    Value<String>? back,
    Value<double>? easeFactor,
    Value<int>? intervalDays,
    Value<int>? repetitions,
    Value<DateTime>? dueAt,
    Value<DateTime?>? lastReviewedAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ReviewCardsCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      interest: interest ?? this.interest,
      front: front ?? this.front,
      back: back ?? this.back,
      easeFactor: easeFactor ?? this.easeFactor,
      intervalDays: intervalDays ?? this.intervalDays,
      repetitions: repetitions ?? this.repetitions,
      dueAt: dueAt ?? this.dueAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (interest.present) {
      map['interest'] = Variable<String>(
        $ReviewCardsTable.$converterinterestn.toSql(interest.value),
      );
    }
    if (front.present) {
      map['front'] = Variable<String>(front.value);
    }
    if (back.present) {
      map['back'] = Variable<String>(back.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewCardsCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('interest: $interest, ')
          ..write('front: $front, ')
          ..write('back: $back, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('repetitions: $repetitions, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LearningPathsTable extends LearningPaths
    with TableInfo<$LearningPathsTable, PathRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearningPathsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserInterest?, String> interest =
      GeneratedColumn<String>(
        'interest',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<UserInterest?>($LearningPathsTable.$converterinterestn);
  @override
  late final GeneratedColumnWithTypeConverter<LearningLevel, String> level =
      GeneratedColumn<String>(
        'level',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LearningLevel>($LearningPathsTable.$converterlevel);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PracticeLanguage?, String>
  practiceLanguage =
      GeneratedColumn<String>(
        'practice_language',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<PracticeLanguage?>(
        $LearningPathsTable.$converterpracticeLanguagen,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    goal,
    title,
    summary,
    interest,
    level,
    createdAt,
    practiceLanguage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning_paths';
  @override
  VerificationContext validateIntegrity(
    Insertable<PathRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    } else if (isInserting) {
      context.missing(_goalMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PathRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PathRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      interest: $LearningPathsTable.$converterinterestn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}interest'],
        ),
      ),
      level: $LearningPathsTable.$converterlevel.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}level'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      practiceLanguage: $LearningPathsTable.$converterpracticeLanguagen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}practice_language'],
        ),
      ),
    );
  }

  @override
  $LearningPathsTable createAlias(String alias) {
    return $LearningPathsTable(attachedDatabase, alias);
  }

  static TypeConverter<UserInterest, String> $converterinterest =
      const UserInterestConverter();
  static TypeConverter<UserInterest?, String?> $converterinterestn =
      NullAwareTypeConverter.wrap($converterinterest);
  static JsonTypeConverter2<LearningLevel, String, String> $converterlevel =
      const EnumNameConverter<LearningLevel>(LearningLevel.values);
  static JsonTypeConverter2<PracticeLanguage, String, String>
  $converterpracticeLanguage = const EnumNameConverter<PracticeLanguage>(
    PracticeLanguage.values,
  );
  static JsonTypeConverter2<PracticeLanguage?, String?, String?>
  $converterpracticeLanguagen = JsonTypeConverter2.asNullable(
    $converterpracticeLanguage,
  );
}

class PathRow extends DataClass implements Insertable<PathRow> {
  final String id;

  /// What the learner asked for, as typed.
  final String goal;
  final String title;
  final String summary;
  final UserInterest? interest;
  final LearningLevel level;
  final DateTime createdAt;

  /// The language its lessons practice speaking; `null` for most paths.
  final PracticeLanguage? practiceLanguage;
  const PathRow({
    required this.id,
    required this.goal,
    required this.title,
    required this.summary,
    this.interest,
    required this.level,
    required this.createdAt,
    this.practiceLanguage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['goal'] = Variable<String>(goal);
    map['title'] = Variable<String>(title);
    map['summary'] = Variable<String>(summary);
    if (!nullToAbsent || interest != null) {
      map['interest'] = Variable<String>(
        $LearningPathsTable.$converterinterestn.toSql(interest),
      );
    }
    {
      map['level'] = Variable<String>(
        $LearningPathsTable.$converterlevel.toSql(level),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || practiceLanguage != null) {
      map['practice_language'] = Variable<String>(
        $LearningPathsTable.$converterpracticeLanguagen.toSql(practiceLanguage),
      );
    }
    return map;
  }

  LearningPathsCompanion toCompanion(bool nullToAbsent) {
    return LearningPathsCompanion(
      id: Value(id),
      goal: Value(goal),
      title: Value(title),
      summary: Value(summary),
      interest: interest == null && nullToAbsent
          ? const Value.absent()
          : Value(interest),
      level: Value(level),
      createdAt: Value(createdAt),
      practiceLanguage: practiceLanguage == null && nullToAbsent
          ? const Value.absent()
          : Value(practiceLanguage),
    );
  }

  factory PathRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PathRow(
      id: serializer.fromJson<String>(json['id']),
      goal: serializer.fromJson<String>(json['goal']),
      title: serializer.fromJson<String>(json['title']),
      summary: serializer.fromJson<String>(json['summary']),
      interest: serializer.fromJson<UserInterest?>(json['interest']),
      level: $LearningPathsTable.$converterlevel.fromJson(
        serializer.fromJson<String>(json['level']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      practiceLanguage: $LearningPathsTable.$converterpracticeLanguagen
          .fromJson(serializer.fromJson<String?>(json['practiceLanguage'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'goal': serializer.toJson<String>(goal),
      'title': serializer.toJson<String>(title),
      'summary': serializer.toJson<String>(summary),
      'interest': serializer.toJson<UserInterest?>(interest),
      'level': serializer.toJson<String>(
        $LearningPathsTable.$converterlevel.toJson(level),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'practiceLanguage': serializer.toJson<String?>(
        $LearningPathsTable.$converterpracticeLanguagen.toJson(
          practiceLanguage,
        ),
      ),
    };
  }

  PathRow copyWith({
    String? id,
    String? goal,
    String? title,
    String? summary,
    Value<UserInterest?> interest = const Value.absent(),
    LearningLevel? level,
    DateTime? createdAt,
    Value<PracticeLanguage?> practiceLanguage = const Value.absent(),
  }) => PathRow(
    id: id ?? this.id,
    goal: goal ?? this.goal,
    title: title ?? this.title,
    summary: summary ?? this.summary,
    interest: interest.present ? interest.value : this.interest,
    level: level ?? this.level,
    createdAt: createdAt ?? this.createdAt,
    practiceLanguage: practiceLanguage.present
        ? practiceLanguage.value
        : this.practiceLanguage,
  );
  PathRow copyWithCompanion(LearningPathsCompanion data) {
    return PathRow(
      id: data.id.present ? data.id.value : this.id,
      goal: data.goal.present ? data.goal.value : this.goal,
      title: data.title.present ? data.title.value : this.title,
      summary: data.summary.present ? data.summary.value : this.summary,
      interest: data.interest.present ? data.interest.value : this.interest,
      level: data.level.present ? data.level.value : this.level,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      practiceLanguage: data.practiceLanguage.present
          ? data.practiceLanguage.value
          : this.practiceLanguage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PathRow(')
          ..write('id: $id, ')
          ..write('goal: $goal, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('interest: $interest, ')
          ..write('level: $level, ')
          ..write('createdAt: $createdAt, ')
          ..write('practiceLanguage: $practiceLanguage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    goal,
    title,
    summary,
    interest,
    level,
    createdAt,
    practiceLanguage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PathRow &&
          other.id == this.id &&
          other.goal == this.goal &&
          other.title == this.title &&
          other.summary == this.summary &&
          other.interest == this.interest &&
          other.level == this.level &&
          other.createdAt == this.createdAt &&
          other.practiceLanguage == this.practiceLanguage);
}

class LearningPathsCompanion extends UpdateCompanion<PathRow> {
  final Value<String> id;
  final Value<String> goal;
  final Value<String> title;
  final Value<String> summary;
  final Value<UserInterest?> interest;
  final Value<LearningLevel> level;
  final Value<DateTime> createdAt;
  final Value<PracticeLanguage?> practiceLanguage;
  final Value<int> rowid;
  const LearningPathsCompanion({
    this.id = const Value.absent(),
    this.goal = const Value.absent(),
    this.title = const Value.absent(),
    this.summary = const Value.absent(),
    this.interest = const Value.absent(),
    this.level = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.practiceLanguage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearningPathsCompanion.insert({
    required String id,
    required String goal,
    required String title,
    required String summary,
    this.interest = const Value.absent(),
    required LearningLevel level,
    required DateTime createdAt,
    this.practiceLanguage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       goal = Value(goal),
       title = Value(title),
       summary = Value(summary),
       level = Value(level),
       createdAt = Value(createdAt);
  static Insertable<PathRow> custom({
    Expression<String>? id,
    Expression<String>? goal,
    Expression<String>? title,
    Expression<String>? summary,
    Expression<String>? interest,
    Expression<String>? level,
    Expression<DateTime>? createdAt,
    Expression<String>? practiceLanguage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goal != null) 'goal': goal,
      if (title != null) 'title': title,
      if (summary != null) 'summary': summary,
      if (interest != null) 'interest': interest,
      if (level != null) 'level': level,
      if (createdAt != null) 'created_at': createdAt,
      if (practiceLanguage != null) 'practice_language': practiceLanguage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearningPathsCompanion copyWith({
    Value<String>? id,
    Value<String>? goal,
    Value<String>? title,
    Value<String>? summary,
    Value<UserInterest?>? interest,
    Value<LearningLevel>? level,
    Value<DateTime>? createdAt,
    Value<PracticeLanguage?>? practiceLanguage,
    Value<int>? rowid,
  }) {
    return LearningPathsCompanion(
      id: id ?? this.id,
      goal: goal ?? this.goal,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      interest: interest ?? this.interest,
      level: level ?? this.level,
      createdAt: createdAt ?? this.createdAt,
      practiceLanguage: practiceLanguage ?? this.practiceLanguage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (interest.present) {
      map['interest'] = Variable<String>(
        $LearningPathsTable.$converterinterestn.toSql(interest.value),
      );
    }
    if (level.present) {
      map['level'] = Variable<String>(
        $LearningPathsTable.$converterlevel.toSql(level.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (practiceLanguage.present) {
      map['practice_language'] = Variable<String>(
        $LearningPathsTable.$converterpracticeLanguagen.toSql(
          practiceLanguage.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningPathsCompanion(')
          ..write('id: $id, ')
          ..write('goal: $goal, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('interest: $interest, ')
          ..write('level: $level, ')
          ..write('createdAt: $createdAt, ')
          ..write('practiceLanguage: $practiceLanguage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PathStepsTable extends PathSteps
    with TableInfo<$PathStepsTable, PathStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PathStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathIdMeta = const VerificationMeta('pathId');
  @override
  late final GeneratedColumn<String> pathId = GeneratedColumn<String>(
    'path_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES learning_paths (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _objectiveMeta = const VerificationMeta(
    'objective',
  );
  @override
  late final GeneratedColumn<String> objective = GeneratedColumn<String>(
    'objective',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
    'conversation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conversation_entries (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _bestScoreMeta = const VerificationMeta(
    'bestScore',
  );
  @override
  late final GeneratedColumn<double> bestScore = GeneratedColumn<double>(
    'best_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _passedAtMeta = const VerificationMeta(
    'passedAt',
  );
  @override
  late final GeneratedColumn<DateTime> passedAt = GeneratedColumn<DateTime>(
    'passed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pathId,
    position,
    title,
    objective,
    conversationId,
    bestScore,
    passedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'path_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<PathStepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('path_id')) {
      context.handle(
        _pathIdMeta,
        pathId.isAcceptableOrUnknown(data['path_id']!, _pathIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pathIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('objective')) {
      context.handle(
        _objectiveMeta,
        objective.isAcceptableOrUnknown(data['objective']!, _objectiveMeta),
      );
    } else if (isInserting) {
      context.missing(_objectiveMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    }
    if (data.containsKey('best_score')) {
      context.handle(
        _bestScoreMeta,
        bestScore.isAcceptableOrUnknown(data['best_score']!, _bestScoreMeta),
      );
    }
    if (data.containsKey('passed_at')) {
      context.handle(
        _passedAtMeta,
        passedAt.isAcceptableOrUnknown(data['passed_at']!, _passedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PathStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PathStepRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pathId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      objective: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}objective'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conversation_id'],
      ),
      bestScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}best_score'],
      ),
      passedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}passed_at'],
      ),
    );
  }

  @override
  $PathStepsTable createAlias(String alias) {
    return $PathStepsTable(attachedDatabase, alias);
  }
}

class PathStepRow extends DataClass implements Insertable<PathStepRow> {
  final String id;
  final String pathId;

  /// Order within the path, from 0.
  final int position;
  final String title;

  /// What the learner can do after this step, in one sentence.
  final String objective;

  /// The step's lesson once started; `null` again if it's deleted, so the
  /// step can be taken again. Passing stays.
  final String? conversationId;

  /// Best quiz score on the lesson so far, from 0 to 1.
  final double? bestScore;

  /// When a quiz first scored enough to pass; `null` until then.
  final DateTime? passedAt;
  const PathStepRow({
    required this.id,
    required this.pathId,
    required this.position,
    required this.title,
    required this.objective,
    this.conversationId,
    this.bestScore,
    this.passedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['path_id'] = Variable<String>(pathId);
    map['position'] = Variable<int>(position);
    map['title'] = Variable<String>(title);
    map['objective'] = Variable<String>(objective);
    if (!nullToAbsent || conversationId != null) {
      map['conversation_id'] = Variable<String>(conversationId);
    }
    if (!nullToAbsent || bestScore != null) {
      map['best_score'] = Variable<double>(bestScore);
    }
    if (!nullToAbsent || passedAt != null) {
      map['passed_at'] = Variable<DateTime>(passedAt);
    }
    return map;
  }

  PathStepsCompanion toCompanion(bool nullToAbsent) {
    return PathStepsCompanion(
      id: Value(id),
      pathId: Value(pathId),
      position: Value(position),
      title: Value(title),
      objective: Value(objective),
      conversationId: conversationId == null && nullToAbsent
          ? const Value.absent()
          : Value(conversationId),
      bestScore: bestScore == null && nullToAbsent
          ? const Value.absent()
          : Value(bestScore),
      passedAt: passedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(passedAt),
    );
  }

  factory PathStepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PathStepRow(
      id: serializer.fromJson<String>(json['id']),
      pathId: serializer.fromJson<String>(json['pathId']),
      position: serializer.fromJson<int>(json['position']),
      title: serializer.fromJson<String>(json['title']),
      objective: serializer.fromJson<String>(json['objective']),
      conversationId: serializer.fromJson<String?>(json['conversationId']),
      bestScore: serializer.fromJson<double?>(json['bestScore']),
      passedAt: serializer.fromJson<DateTime?>(json['passedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'pathId': serializer.toJson<String>(pathId),
      'position': serializer.toJson<int>(position),
      'title': serializer.toJson<String>(title),
      'objective': serializer.toJson<String>(objective),
      'conversationId': serializer.toJson<String?>(conversationId),
      'bestScore': serializer.toJson<double?>(bestScore),
      'passedAt': serializer.toJson<DateTime?>(passedAt),
    };
  }

  PathStepRow copyWith({
    String? id,
    String? pathId,
    int? position,
    String? title,
    String? objective,
    Value<String?> conversationId = const Value.absent(),
    Value<double?> bestScore = const Value.absent(),
    Value<DateTime?> passedAt = const Value.absent(),
  }) => PathStepRow(
    id: id ?? this.id,
    pathId: pathId ?? this.pathId,
    position: position ?? this.position,
    title: title ?? this.title,
    objective: objective ?? this.objective,
    conversationId: conversationId.present
        ? conversationId.value
        : this.conversationId,
    bestScore: bestScore.present ? bestScore.value : this.bestScore,
    passedAt: passedAt.present ? passedAt.value : this.passedAt,
  );
  PathStepRow copyWithCompanion(PathStepsCompanion data) {
    return PathStepRow(
      id: data.id.present ? data.id.value : this.id,
      pathId: data.pathId.present ? data.pathId.value : this.pathId,
      position: data.position.present ? data.position.value : this.position,
      title: data.title.present ? data.title.value : this.title,
      objective: data.objective.present ? data.objective.value : this.objective,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      bestScore: data.bestScore.present ? data.bestScore.value : this.bestScore,
      passedAt: data.passedAt.present ? data.passedAt.value : this.passedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PathStepRow(')
          ..write('id: $id, ')
          ..write('pathId: $pathId, ')
          ..write('position: $position, ')
          ..write('title: $title, ')
          ..write('objective: $objective, ')
          ..write('conversationId: $conversationId, ')
          ..write('bestScore: $bestScore, ')
          ..write('passedAt: $passedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pathId,
    position,
    title,
    objective,
    conversationId,
    bestScore,
    passedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PathStepRow &&
          other.id == this.id &&
          other.pathId == this.pathId &&
          other.position == this.position &&
          other.title == this.title &&
          other.objective == this.objective &&
          other.conversationId == this.conversationId &&
          other.bestScore == this.bestScore &&
          other.passedAt == this.passedAt);
}

class PathStepsCompanion extends UpdateCompanion<PathStepRow> {
  final Value<String> id;
  final Value<String> pathId;
  final Value<int> position;
  final Value<String> title;
  final Value<String> objective;
  final Value<String?> conversationId;
  final Value<double?> bestScore;
  final Value<DateTime?> passedAt;
  final Value<int> rowid;
  const PathStepsCompanion({
    this.id = const Value.absent(),
    this.pathId = const Value.absent(),
    this.position = const Value.absent(),
    this.title = const Value.absent(),
    this.objective = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.bestScore = const Value.absent(),
    this.passedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PathStepsCompanion.insert({
    required String id,
    required String pathId,
    required int position,
    required String title,
    required String objective,
    this.conversationId = const Value.absent(),
    this.bestScore = const Value.absent(),
    this.passedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       pathId = Value(pathId),
       position = Value(position),
       title = Value(title),
       objective = Value(objective);
  static Insertable<PathStepRow> custom({
    Expression<String>? id,
    Expression<String>? pathId,
    Expression<int>? position,
    Expression<String>? title,
    Expression<String>? objective,
    Expression<String>? conversationId,
    Expression<double>? bestScore,
    Expression<DateTime>? passedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pathId != null) 'path_id': pathId,
      if (position != null) 'position': position,
      if (title != null) 'title': title,
      if (objective != null) 'objective': objective,
      if (conversationId != null) 'conversation_id': conversationId,
      if (bestScore != null) 'best_score': bestScore,
      if (passedAt != null) 'passed_at': passedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PathStepsCompanion copyWith({
    Value<String>? id,
    Value<String>? pathId,
    Value<int>? position,
    Value<String>? title,
    Value<String>? objective,
    Value<String?>? conversationId,
    Value<double?>? bestScore,
    Value<DateTime?>? passedAt,
    Value<int>? rowid,
  }) {
    return PathStepsCompanion(
      id: id ?? this.id,
      pathId: pathId ?? this.pathId,
      position: position ?? this.position,
      title: title ?? this.title,
      objective: objective ?? this.objective,
      conversationId: conversationId ?? this.conversationId,
      bestScore: bestScore ?? this.bestScore,
      passedAt: passedAt ?? this.passedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pathId.present) {
      map['path_id'] = Variable<String>(pathId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (objective.present) {
      map['objective'] = Variable<String>(objective.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (bestScore.present) {
      map['best_score'] = Variable<double>(bestScore.value);
    }
    if (passedAt.present) {
      map['passed_at'] = Variable<DateTime>(passedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PathStepsCompanion(')
          ..write('id: $id, ')
          ..write('pathId: $pathId, ')
          ..write('position: $position, ')
          ..write('title: $title, ')
          ..write('objective: $objective, ')
          ..write('conversationId: $conversationId, ')
          ..write('bestScore: $bestScore, ')
          ..write('passedAt: $passedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewLogsTable extends ReviewLogs
    with TableInfo<$ReviewLogsTable, ReviewLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES review_cards (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ReviewGrade?, String> grade =
      GeneratedColumn<String>(
        'grade',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<ReviewGrade?>($ReviewLogsTable.$convertergraden);
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewedAt = GeneratedColumn<DateTime>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, cardId, grade, reviewedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      grade: $ReviewLogsTable.$convertergraden.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}grade'],
        ),
      ),
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $ReviewLogsTable createAlias(String alias) {
    return $ReviewLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ReviewGrade, String, String> $convertergrade =
      const EnumNameConverter<ReviewGrade>(ReviewGrade.values);
  static JsonTypeConverter2<ReviewGrade?, String?, String?> $convertergraden =
      JsonTypeConverter2.asNullable($convertergrade);
}

class ReviewLogRow extends DataClass implements Insertable<ReviewLogRow> {
  final String id;
  final String cardId;

  /// `null` for reviews from before the log, which kept no grade.
  final ReviewGrade? grade;
  final DateTime reviewedAt;
  const ReviewLogRow({
    required this.id,
    required this.cardId,
    this.grade,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['card_id'] = Variable<String>(cardId);
    if (!nullToAbsent || grade != null) {
      map['grade'] = Variable<String>(
        $ReviewLogsTable.$convertergraden.toSql(grade),
      );
    }
    map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    return map;
  }

  ReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return ReviewLogsCompanion(
      id: Value(id),
      cardId: Value(cardId),
      grade: grade == null && nullToAbsent
          ? const Value.absent()
          : Value(grade),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory ReviewLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewLogRow(
      id: serializer.fromJson<String>(json['id']),
      cardId: serializer.fromJson<String>(json['cardId']),
      grade: $ReviewLogsTable.$convertergraden.fromJson(
        serializer.fromJson<String?>(json['grade']),
      ),
      reviewedAt: serializer.fromJson<DateTime>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cardId': serializer.toJson<String>(cardId),
      'grade': serializer.toJson<String?>(
        $ReviewLogsTable.$convertergraden.toJson(grade),
      ),
      'reviewedAt': serializer.toJson<DateTime>(reviewedAt),
    };
  }

  ReviewLogRow copyWith({
    String? id,
    String? cardId,
    Value<ReviewGrade?> grade = const Value.absent(),
    DateTime? reviewedAt,
  }) => ReviewLogRow(
    id: id ?? this.id,
    cardId: cardId ?? this.cardId,
    grade: grade.present ? grade.value : this.grade,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  ReviewLogRow copyWithCompanion(ReviewLogsCompanion data) {
    return ReviewLogRow(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      grade: data.grade.present ? data.grade.value : this.grade,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewLogRow(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('grade: $grade, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cardId, grade, reviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewLogRow &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.grade == this.grade &&
          other.reviewedAt == this.reviewedAt);
}

class ReviewLogsCompanion extends UpdateCompanion<ReviewLogRow> {
  final Value<String> id;
  final Value<String> cardId;
  final Value<ReviewGrade?> grade;
  final Value<DateTime> reviewedAt;
  final Value<int> rowid;
  const ReviewLogsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.grade = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewLogsCompanion.insert({
    required String id,
    required String cardId,
    this.grade = const Value.absent(),
    required DateTime reviewedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cardId = Value(cardId),
       reviewedAt = Value(reviewedAt);
  static Insertable<ReviewLogRow> custom({
    Expression<String>? id,
    Expression<String>? cardId,
    Expression<String>? grade,
    Expression<DateTime>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (grade != null) 'grade': grade,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? cardId,
    Value<ReviewGrade?>? grade,
    Value<DateTime>? reviewedAt,
    Value<int>? rowid,
  }) {
    return ReviewLogsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      grade: grade ?? this.grade,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(
        $ReviewLogsTable.$convertergraden.toSql(grade.value),
      );
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewLogsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('grade: $grade, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomTopicsTable extends CustomTopics
    with TableInfo<$CustomTopicsTable, CustomTopicRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomTopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TopicColor, String> color =
      GeneratedColumn<String>(
        'color',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TopicColor>($CustomTopicsTable.$convertercolor);
  @override
  late final GeneratedColumnWithTypeConverter<TopicIcon, String> icon =
      GeneratedColumn<String>(
        'icon',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TopicIcon>($CustomTopicsTable.$convertericon);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> starters =
      GeneratedColumn<String>(
        'starters',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($CustomTopicsTable.$converterstarters);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    color,
    icon,
    createdAt,
    starters,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomTopicRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomTopicRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomTopicRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: $CustomTopicsTable.$convertercolor.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}color'],
        )!,
      ),
      icon: $CustomTopicsTable.$convertericon.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}icon'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      starters: $CustomTopicsTable.$converterstarters.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}starters'],
        )!,
      ),
    );
  }

  @override
  $CustomTopicsTable createAlias(String alias) {
    return $CustomTopicsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TopicColor, String, String> $convertercolor =
      const EnumNameConverter<TopicColor>(TopicColor.values);
  static JsonTypeConverter2<TopicIcon, String, String> $convertericon =
      const EnumNameConverter<TopicIcon>(TopicIcon.values);
  static TypeConverter<List<String>, String> $converterstarters =
      const StringListConverter();
}

class CustomTopicRow extends DataClass implements Insertable<CustomTopicRow> {
  final String id;
  final String name;
  final TopicColor color;
  final TopicIcon icon;
  final DateTime createdAt;
  final List<String> starters;
  const CustomTopicRow({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    required this.createdAt,
    required this.starters,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    {
      map['color'] = Variable<String>(
        $CustomTopicsTable.$convertercolor.toSql(color),
      );
    }
    {
      map['icon'] = Variable<String>(
        $CustomTopicsTable.$convertericon.toSql(icon),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    {
      map['starters'] = Variable<String>(
        $CustomTopicsTable.$converterstarters.toSql(starters),
      );
    }
    return map;
  }

  CustomTopicsCompanion toCompanion(bool nullToAbsent) {
    return CustomTopicsCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      icon: Value(icon),
      createdAt: Value(createdAt),
      starters: Value(starters),
    );
  }

  factory CustomTopicRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomTopicRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: $CustomTopicsTable.$convertercolor.fromJson(
        serializer.fromJson<String>(json['color']),
      ),
      icon: $CustomTopicsTable.$convertericon.fromJson(
        serializer.fromJson<String>(json['icon']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      starters: serializer.fromJson<List<String>>(json['starters']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String>(
        $CustomTopicsTable.$convertercolor.toJson(color),
      ),
      'icon': serializer.toJson<String>(
        $CustomTopicsTable.$convertericon.toJson(icon),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'starters': serializer.toJson<List<String>>(starters),
    };
  }

  CustomTopicRow copyWith({
    String? id,
    String? name,
    TopicColor? color,
    TopicIcon? icon,
    DateTime? createdAt,
    List<String>? starters,
  }) => CustomTopicRow(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color ?? this.color,
    icon: icon ?? this.icon,
    createdAt: createdAt ?? this.createdAt,
    starters: starters ?? this.starters,
  );
  CustomTopicRow copyWithCompanion(CustomTopicsCompanion data) {
    return CustomTopicRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      icon: data.icon.present ? data.icon.value : this.icon,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      starters: data.starters.present ? data.starters.value : this.starters,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomTopicRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('createdAt: $createdAt, ')
          ..write('starters: $starters')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, color, icon, createdAt, starters);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomTopicRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.icon == this.icon &&
          other.createdAt == this.createdAt &&
          other.starters == this.starters);
}

class CustomTopicsCompanion extends UpdateCompanion<CustomTopicRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<TopicColor> color;
  final Value<TopicIcon> icon;
  final Value<DateTime> createdAt;
  final Value<List<String>> starters;
  final Value<int> rowid;
  const CustomTopicsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.icon = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.starters = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomTopicsCompanion.insert({
    required String id,
    required String name,
    required TopicColor color,
    required TopicIcon icon,
    required DateTime createdAt,
    this.starters = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       color = Value(color),
       icon = Value(icon),
       createdAt = Value(createdAt);
  static Insertable<CustomTopicRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? color,
    Expression<String>? icon,
    Expression<DateTime>? createdAt,
    Expression<String>? starters,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (icon != null) 'icon': icon,
      if (createdAt != null) 'created_at': createdAt,
      if (starters != null) 'starters': starters,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomTopicsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<TopicColor>? color,
    Value<TopicIcon>? icon,
    Value<DateTime>? createdAt,
    Value<List<String>>? starters,
    Value<int>? rowid,
  }) {
    return CustomTopicsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
      starters: starters ?? this.starters,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(
        $CustomTopicsTable.$convertercolor.toSql(color.value),
      );
    }
    if (icon.present) {
      map['icon'] = Variable<String>(
        $CustomTopicsTable.$convertericon.toSql(icon.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (starters.present) {
      map['starters'] = Variable<String>(
        $CustomTopicsTable.$converterstarters.toSql(starters.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomTopicsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('createdAt: $createdAt, ')
          ..write('starters: $starters, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ConversationEntriesTable conversationEntries =
      $ConversationEntriesTable(this);
  late final $ConversationMessagesTable conversationMessages =
      $ConversationMessagesTable(this);
  late final $QuizResultsTable quizResults = $QuizResultsTable(this);
  late final $ReviewCardsTable reviewCards = $ReviewCardsTable(this);
  late final $LearningPathsTable learningPaths = $LearningPathsTable(this);
  late final $PathStepsTable pathSteps = $PathStepsTable(this);
  late final $ReviewLogsTable reviewLogs = $ReviewLogsTable(this);
  late final $CustomTopicsTable customTopics = $CustomTopicsTable(this);
  late final Index conversationInterestCreatedAt = Index(
    'conversation_interest_created_at',
    'CREATE INDEX conversation_interest_created_at ON conversation_entries (interest, created_at)',
  );
  late final Index messageConversationCreatedAt = Index(
    'message_conversation_created_at',
    'CREATE INDEX message_conversation_created_at ON conversation_messages (conversation_id, created_at)',
  );
  late final Index pathStepPathPosition = Index(
    'path_step_path_position',
    'CREATE INDEX path_step_path_position ON path_steps (path_id, position)',
  );
  late final Index pathStepConversation = Index(
    'path_step_conversation',
    'CREATE INDEX path_step_conversation ON path_steps (conversation_id)',
  );
  late final Index reviewLogReviewedAt = Index(
    'review_log_reviewed_at',
    'CREATE INDEX review_log_reviewed_at ON review_logs (reviewed_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    conversationEntries,
    conversationMessages,
    quizResults,
    reviewCards,
    learningPaths,
    pathSteps,
    reviewLogs,
    customTopics,
    conversationInterestCreatedAt,
    messageConversationCreatedAt,
    pathStepPathPosition,
    pathStepConversation,
    reviewLogReviewedAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'conversation_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('conversation_messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'conversation_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quiz_results', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'conversation_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('review_cards', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'learning_paths',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('path_steps', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'conversation_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('path_steps', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'review_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('review_logs', kind: UpdateKind.delete)],
    ),
  ]);
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ConversationEntriesTableCreateCompanionBuilder =
    ConversationEntriesCompanion Function({
      required String id,
      Value<UserInterest?> interest,
      required String question,
      required String answer,
      required DateTime createdAt,
      Value<LearningLevel?> level,
      Value<AnswerInsights?> insights,
      Value<PracticeLanguage?> practiceLanguage,
      Value<int> rowid,
    });
typedef $$ConversationEntriesTableUpdateCompanionBuilder =
    ConversationEntriesCompanion Function({
      Value<String> id,
      Value<UserInterest?> interest,
      Value<String> question,
      Value<String> answer,
      Value<DateTime> createdAt,
      Value<LearningLevel?> level,
      Value<AnswerInsights?> insights,
      Value<PracticeLanguage?> practiceLanguage,
      Value<int> rowid,
    });

final class $$ConversationEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ConversationEntriesTable,
          ConversationRow
        > {
  $$ConversationEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ConversationMessagesTable, List<MessageRow>>
  _conversationMessagesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.conversationMessages,
        aliasName:
            'conversation_entries__id__conversation_messages__conversation_id',
      );

  $$ConversationMessagesTableProcessedTableManager
  get conversationMessagesRefs {
    final manager = $$ConversationMessagesTableTableManager(
      $_db,
      $_db.conversationMessages,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _conversationMessagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuizResultsTable, List<QuizResultRow>>
  _quizResultsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.quizResults,
    aliasName: 'conversation_entries__id__quiz_results__conversation_id',
  );

  $$QuizResultsTableProcessedTableManager get quizResultsRefs {
    final manager = $$QuizResultsTableTableManager(
      $_db,
      $_db.quizResults,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_quizResultsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReviewCardsTable, List<ReviewCardRow>>
  _reviewCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reviewCards,
    aliasName: 'conversation_entries__id__review_cards__conversation_id',
  );

  $$ReviewCardsTableProcessedTableManager get reviewCardsRefs {
    final manager = $$ReviewCardsTableTableManager(
      $_db,
      $_db.reviewCards,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PathStepsTable, List<PathStepRow>>
  _pathStepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pathSteps,
    aliasName: 'conversation_entries__id__path_steps__conversation_id',
  );

  $$PathStepsTableProcessedTableManager get pathStepsRefs {
    final manager = $$PathStepsTableTableManager(
      $_db,
      $_db.pathSteps,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pathStepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ConversationEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ConversationEntriesTable> {
  $$ConversationEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserInterest?, UserInterest, String>
  get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get question => $composableBuilder(
    column: $table.question,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LearningLevel?, LearningLevel, String>
  get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<AnswerInsights?, AnswerInsights, String>
  get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<PracticeLanguage?, PracticeLanguage, String>
  get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> conversationMessagesRefs(
    Expression<bool> Function($$ConversationMessagesTableFilterComposer f) f,
  ) {
    final $$ConversationMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversationMessages,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationMessagesTableFilterComposer(
            $db: $db,
            $table: $db.conversationMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quizResultsRefs(
    Expression<bool> Function($$QuizResultsTableFilterComposer f) f,
  ) {
    final $$QuizResultsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quizResults,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuizResultsTableFilterComposer(
            $db: $db,
            $table: $db.quizResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reviewCardsRefs(
    Expression<bool> Function($$ReviewCardsTableFilterComposer f) f,
  ) {
    final $$ReviewCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewCards,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewCardsTableFilterComposer(
            $db: $db,
            $table: $db.reviewCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pathStepsRefs(
    Expression<bool> Function($$PathStepsTableFilterComposer f) f,
  ) {
    final $$PathStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pathSteps,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PathStepsTableFilterComposer(
            $db: $db,
            $table: $db.pathSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConversationEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ConversationEntriesTable> {
  $$ConversationEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get question => $composableBuilder(
    column: $table.question,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConversationEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConversationEntriesTable> {
  $$ConversationEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserInterest?, String> get interest =>
      $composableBuilder(column: $table.interest, builder: (column) => column);

  GeneratedColumn<String> get question =>
      $composableBuilder(column: $table.question, builder: (column) => column);

  GeneratedColumn<String> get answer =>
      $composableBuilder(column: $table.answer, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearningLevel?, String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AnswerInsights?, String> get insights =>
      $composableBuilder(column: $table.insights, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PracticeLanguage?, String>
  get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => column,
  );

  Expression<T> conversationMessagesRefs<T extends Object>(
    Expression<T> Function($$ConversationMessagesTableAnnotationComposer a) f,
  ) {
    final $$ConversationMessagesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.conversationMessages,
          getReferencedColumn: (t) => t.conversationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationMessagesTableAnnotationComposer(
                $db: $db,
                $table: $db.conversationMessages,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quizResultsRefs<T extends Object>(
    Expression<T> Function($$QuizResultsTableAnnotationComposer a) f,
  ) {
    final $$QuizResultsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quizResults,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuizResultsTableAnnotationComposer(
            $db: $db,
            $table: $db.quizResults,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reviewCardsRefs<T extends Object>(
    Expression<T> Function($$ReviewCardsTableAnnotationComposer a) f,
  ) {
    final $$ReviewCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewCards,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviewCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pathStepsRefs<T extends Object>(
    Expression<T> Function($$PathStepsTableAnnotationComposer a) f,
  ) {
    final $$PathStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pathSteps,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PathStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.pathSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConversationEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConversationEntriesTable,
          ConversationRow,
          $$ConversationEntriesTableFilterComposer,
          $$ConversationEntriesTableOrderingComposer,
          $$ConversationEntriesTableAnnotationComposer,
          $$ConversationEntriesTableCreateCompanionBuilder,
          $$ConversationEntriesTableUpdateCompanionBuilder,
          (ConversationRow, $$ConversationEntriesTableReferences),
          ConversationRow,
          PrefetchHooks Function({
            bool conversationMessagesRefs,
            bool quizResultsRefs,
            bool reviewCardsRefs,
            bool pathStepsRefs,
          })
        > {
  $$ConversationEntriesTableTableManager(
    _$AppDatabase db,
    $ConversationEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConversationEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConversationEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConversationEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                Value<String> question = const Value.absent(),
                Value<String> answer = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<LearningLevel?> level = const Value.absent(),
                Value<AnswerInsights?> insights = const Value.absent(),
                Value<PracticeLanguage?> practiceLanguage =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationEntriesCompanion(
                id: id,
                interest: interest,
                question: question,
                answer: answer,
                createdAt: createdAt,
                level: level,
                insights: insights,
                practiceLanguage: practiceLanguage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<UserInterest?> interest = const Value.absent(),
                required String question,
                required String answer,
                required DateTime createdAt,
                Value<LearningLevel?> level = const Value.absent(),
                Value<AnswerInsights?> insights = const Value.absent(),
                Value<PracticeLanguage?> practiceLanguage =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationEntriesCompanion.insert(
                id: id,
                interest: interest,
                question: question,
                answer: answer,
                createdAt: createdAt,
                level: level,
                insights: insights,
                practiceLanguage: practiceLanguage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ConversationEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                conversationMessagesRefs = false,
                quizResultsRefs = false,
                reviewCardsRefs = false,
                pathStepsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (conversationMessagesRefs) db.conversationMessages,
                    if (quizResultsRefs) db.quizResults,
                    if (reviewCardsRefs) db.reviewCards,
                    if (pathStepsRefs) db.pathSteps,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (conversationMessagesRefs)
                        await $_getPrefetchedData<
                          ConversationRow,
                          $ConversationEntriesTable,
                          MessageRow
                        >(
                          currentTable: table,
                          referencedTable: $$ConversationEntriesTableReferences
                              ._conversationMessagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConversationEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).conversationMessagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.conversationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quizResultsRefs)
                        await $_getPrefetchedData<
                          ConversationRow,
                          $ConversationEntriesTable,
                          QuizResultRow
                        >(
                          currentTable: table,
                          referencedTable: $$ConversationEntriesTableReferences
                              ._quizResultsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConversationEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).quizResultsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.conversationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (reviewCardsRefs)
                        await $_getPrefetchedData<
                          ConversationRow,
                          $ConversationEntriesTable,
                          ReviewCardRow
                        >(
                          currentTable: table,
                          referencedTable: $$ConversationEntriesTableReferences
                              ._reviewCardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConversationEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).reviewCardsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.conversationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pathStepsRefs)
                        await $_getPrefetchedData<
                          ConversationRow,
                          $ConversationEntriesTable,
                          PathStepRow
                        >(
                          currentTable: table,
                          referencedTable: $$ConversationEntriesTableReferences
                              ._pathStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConversationEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).pathStepsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.conversationId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ConversationEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConversationEntriesTable,
      ConversationRow,
      $$ConversationEntriesTableFilterComposer,
      $$ConversationEntriesTableOrderingComposer,
      $$ConversationEntriesTableAnnotationComposer,
      $$ConversationEntriesTableCreateCompanionBuilder,
      $$ConversationEntriesTableUpdateCompanionBuilder,
      (ConversationRow, $$ConversationEntriesTableReferences),
      ConversationRow,
      PrefetchHooks Function({
        bool conversationMessagesRefs,
        bool quizResultsRefs,
        bool reviewCardsRefs,
        bool pathStepsRefs,
      })
    >;
typedef $$ConversationMessagesTableCreateCompanionBuilder =
    ConversationMessagesCompanion Function({
      required String id,
      required String conversationId,
      required MessageRole role,
      required String body,
      required DateTime createdAt,
      Value<AnswerInsights?> insights,
      Value<int> rowid,
    });
typedef $$ConversationMessagesTableUpdateCompanionBuilder =
    ConversationMessagesCompanion Function({
      Value<String> id,
      Value<String> conversationId,
      Value<MessageRole> role,
      Value<String> body,
      Value<DateTime> createdAt,
      Value<AnswerInsights?> insights,
      Value<int> rowid,
    });

final class $$ConversationMessagesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ConversationMessagesTable, MessageRow> {
  $$ConversationMessagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ConversationEntriesTable _conversationIdTable(_$AppDatabase db) =>
      db.conversationEntries.createAlias(
        'conversation_messages__conversation_id__conversation_entries__id',
      );

  $$ConversationEntriesTableProcessedTableManager get conversationId {
    final $_column = $_itemColumn<String>('conversation_id')!;

    final manager = $$ConversationEntriesTableTableManager(
      $_db,
      $_db.conversationEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ConversationMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $ConversationMessagesTable> {
  $$ConversationMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MessageRole, MessageRole, String> get role =>
      $composableBuilder(
        column: $table.role,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AnswerInsights?, AnswerInsights, String>
  get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ConversationEntriesTableFilterComposer get conversationId {
    final $$ConversationEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversationEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationEntriesTableFilterComposer(
            $db: $db,
            $table: $db.conversationEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConversationMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $ConversationMessagesTable> {
  $$ConversationMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insights => $composableBuilder(
    column: $table.insights,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConversationEntriesTableOrderingComposer get conversationId {
    final $$ConversationEntriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableOrderingComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ConversationMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConversationMessagesTable> {
  $$ConversationMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MessageRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AnswerInsights?, String> get insights =>
      $composableBuilder(column: $table.insights, builder: (column) => column);

  $$ConversationEntriesTableAnnotationComposer get conversationId {
    final $$ConversationEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ConversationMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConversationMessagesTable,
          MessageRow,
          $$ConversationMessagesTableFilterComposer,
          $$ConversationMessagesTableOrderingComposer,
          $$ConversationMessagesTableAnnotationComposer,
          $$ConversationMessagesTableCreateCompanionBuilder,
          $$ConversationMessagesTableUpdateCompanionBuilder,
          (MessageRow, $$ConversationMessagesTableReferences),
          MessageRow,
          PrefetchHooks Function({bool conversationId})
        > {
  $$ConversationMessagesTableTableManager(
    _$AppDatabase db,
    $ConversationMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConversationMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConversationMessagesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConversationMessagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> conversationId = const Value.absent(),
                Value<MessageRole> role = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<AnswerInsights?> insights = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationMessagesCompanion(
                id: id,
                conversationId: conversationId,
                role: role,
                body: body,
                createdAt: createdAt,
                insights: insights,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String conversationId,
                required MessageRole role,
                required String body,
                required DateTime createdAt,
                Value<AnswerInsights?> insights = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConversationMessagesCompanion.insert(
                id: id,
                conversationId: conversationId,
                role: role,
                body: body,
                createdAt: createdAt,
                insights: insights,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ConversationMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({conversationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (conversationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.conversationId,
                                referencedTable:
                                    $$ConversationMessagesTableReferences
                                        ._conversationIdTable(db),
                                referencedColumn:
                                    $$ConversationMessagesTableReferences
                                        ._conversationIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ConversationMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConversationMessagesTable,
      MessageRow,
      $$ConversationMessagesTableFilterComposer,
      $$ConversationMessagesTableOrderingComposer,
      $$ConversationMessagesTableAnnotationComposer,
      $$ConversationMessagesTableCreateCompanionBuilder,
      $$ConversationMessagesTableUpdateCompanionBuilder,
      (MessageRow, $$ConversationMessagesTableReferences),
      MessageRow,
      PrefetchHooks Function({bool conversationId})
    >;
typedef $$QuizResultsTableCreateCompanionBuilder =
    QuizResultsCompanion Function({
      required String id,
      Value<String?> conversationId,
      Value<UserInterest?> interest,
      Value<LearningLevel?> level,
      required int correctCount,
      required int questionCount,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$QuizResultsTableUpdateCompanionBuilder =
    QuizResultsCompanion Function({
      Value<String> id,
      Value<String?> conversationId,
      Value<UserInterest?> interest,
      Value<LearningLevel?> level,
      Value<int> correctCount,
      Value<int> questionCount,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$QuizResultsTableReferences
    extends BaseReferences<_$AppDatabase, $QuizResultsTable, QuizResultRow> {
  $$QuizResultsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ConversationEntriesTable _conversationIdTable(_$AppDatabase db) => db
      .conversationEntries
      .createAlias('quiz_results__conversation_id__conversation_entries__id');

  $$ConversationEntriesTableProcessedTableManager? get conversationId {
    final $_column = $_itemColumn<String>('conversation_id');
    if ($_column == null) return null;
    final manager = $$ConversationEntriesTableTableManager(
      $_db,
      $_db.conversationEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuizResultsTableFilterComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserInterest?, UserInterest, String>
  get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LearningLevel?, LearningLevel, String>
  get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ConversationEntriesTableFilterComposer get conversationId {
    final $$ConversationEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversationEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationEntriesTableFilterComposer(
            $db: $db,
            $table: $db.conversationEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuizResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConversationEntriesTableOrderingComposer get conversationId {
    final $$ConversationEntriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableOrderingComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$QuizResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuizResultsTable> {
  $$QuizResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserInterest?, String> get interest =>
      $composableBuilder(column: $table.interest, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearningLevel?, String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get correctCount => $composableBuilder(
    column: $table.correctCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get questionCount => $composableBuilder(
    column: $table.questionCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ConversationEntriesTableAnnotationComposer get conversationId {
    final $$ConversationEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$QuizResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuizResultsTable,
          QuizResultRow,
          $$QuizResultsTableFilterComposer,
          $$QuizResultsTableOrderingComposer,
          $$QuizResultsTableAnnotationComposer,
          $$QuizResultsTableCreateCompanionBuilder,
          $$QuizResultsTableUpdateCompanionBuilder,
          (QuizResultRow, $$QuizResultsTableReferences),
          QuizResultRow,
          PrefetchHooks Function({bool conversationId})
        > {
  $$QuizResultsTableTableManager(_$AppDatabase db, $QuizResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuizResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuizResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuizResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> conversationId = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                Value<LearningLevel?> level = const Value.absent(),
                Value<int> correctCount = const Value.absent(),
                Value<int> questionCount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuizResultsCompanion(
                id: id,
                conversationId: conversationId,
                interest: interest,
                level: level,
                correctCount: correctCount,
                questionCount: questionCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> conversationId = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                Value<LearningLevel?> level = const Value.absent(),
                required int correctCount,
                required int questionCount,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => QuizResultsCompanion.insert(
                id: id,
                conversationId: conversationId,
                interest: interest,
                level: level,
                correctCount: correctCount,
                questionCount: questionCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuizResultsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({conversationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (conversationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.conversationId,
                                referencedTable: $$QuizResultsTableReferences
                                    ._conversationIdTable(db),
                                referencedColumn: $$QuizResultsTableReferences
                                    ._conversationIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$QuizResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuizResultsTable,
      QuizResultRow,
      $$QuizResultsTableFilterComposer,
      $$QuizResultsTableOrderingComposer,
      $$QuizResultsTableAnnotationComposer,
      $$QuizResultsTableCreateCompanionBuilder,
      $$QuizResultsTableUpdateCompanionBuilder,
      (QuizResultRow, $$QuizResultsTableReferences),
      QuizResultRow,
      PrefetchHooks Function({bool conversationId})
    >;
typedef $$ReviewCardsTableCreateCompanionBuilder =
    ReviewCardsCompanion Function({
      required String id,
      Value<String?> conversationId,
      Value<UserInterest?> interest,
      required String front,
      required String back,
      required double easeFactor,
      required int intervalDays,
      required int repetitions,
      required DateTime dueAt,
      Value<DateTime?> lastReviewedAt,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ReviewCardsTableUpdateCompanionBuilder =
    ReviewCardsCompanion Function({
      Value<String> id,
      Value<String?> conversationId,
      Value<UserInterest?> interest,
      Value<String> front,
      Value<String> back,
      Value<double> easeFactor,
      Value<int> intervalDays,
      Value<int> repetitions,
      Value<DateTime> dueAt,
      Value<DateTime?> lastReviewedAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ReviewCardsTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewCardsTable, ReviewCardRow> {
  $$ReviewCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ConversationEntriesTable _conversationIdTable(_$AppDatabase db) => db
      .conversationEntries
      .createAlias('review_cards__conversation_id__conversation_entries__id');

  $$ConversationEntriesTableProcessedTableManager? get conversationId {
    final $_column = $_itemColumn<String>('conversation_id');
    if ($_column == null) return null;
    final manager = $$ConversationEntriesTableTableManager(
      $_db,
      $_db.conversationEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReviewLogsTable, List<ReviewLogRow>>
  _reviewLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reviewLogs,
    aliasName: 'review_cards__id__review_logs__card_id',
  );

  $$ReviewLogsTableProcessedTableManager get reviewLogsRefs {
    final manager = $$ReviewLogsTableTableManager(
      $_db,
      $_db.reviewLogs,
    ).filter((f) => f.cardId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReviewCardsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewCardsTable> {
  $$ReviewCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserInterest?, UserInterest, String>
  get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get front => $composableBuilder(
    column: $table.front,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get back => $composableBuilder(
    column: $table.back,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ConversationEntriesTableFilterComposer get conversationId {
    final $$ConversationEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversationEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationEntriesTableFilterComposer(
            $db: $db,
            $table: $db.conversationEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> reviewLogsRefs(
    Expression<bool> Function($$ReviewLogsTableFilterComposer f) f,
  ) {
    final $$ReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewLogs,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.reviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReviewCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewCardsTable> {
  $$ReviewCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get front => $composableBuilder(
    column: $table.front,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get back => $composableBuilder(
    column: $table.back,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConversationEntriesTableOrderingComposer get conversationId {
    final $$ConversationEntriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableOrderingComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ReviewCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewCardsTable> {
  $$ReviewCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserInterest?, String> get interest =>
      $composableBuilder(column: $table.interest, builder: (column) => column);

  GeneratedColumn<String> get front =>
      $composableBuilder(column: $table.front, builder: (column) => column);

  GeneratedColumn<String> get back =>
      $composableBuilder(column: $table.back, builder: (column) => column);

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReviewedAt => $composableBuilder(
    column: $table.lastReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ConversationEntriesTableAnnotationComposer get conversationId {
    final $$ConversationEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> reviewLogsRefs<T extends Object>(
    Expression<T> Function($$ReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$ReviewLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewLogs,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReviewCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewCardsTable,
          ReviewCardRow,
          $$ReviewCardsTableFilterComposer,
          $$ReviewCardsTableOrderingComposer,
          $$ReviewCardsTableAnnotationComposer,
          $$ReviewCardsTableCreateCompanionBuilder,
          $$ReviewCardsTableUpdateCompanionBuilder,
          (ReviewCardRow, $$ReviewCardsTableReferences),
          ReviewCardRow,
          PrefetchHooks Function({bool conversationId, bool reviewLogsRefs})
        > {
  $$ReviewCardsTableTableManager(_$AppDatabase db, $ReviewCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> conversationId = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                Value<String> front = const Value.absent(),
                Value<String> back = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewCardsCompanion(
                id: id,
                conversationId: conversationId,
                interest: interest,
                front: front,
                back: back,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                dueAt: dueAt,
                lastReviewedAt: lastReviewedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> conversationId = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                required String front,
                required String back,
                required double easeFactor,
                required int intervalDays,
                required int repetitions,
                required DateTime dueAt,
                Value<DateTime?> lastReviewedAt = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ReviewCardsCompanion.insert(
                id: id,
                conversationId: conversationId,
                interest: interest,
                front: front,
                back: back,
                easeFactor: easeFactor,
                intervalDays: intervalDays,
                repetitions: repetitions,
                dueAt: dueAt,
                lastReviewedAt: lastReviewedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReviewCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({conversationId = false, reviewLogsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (reviewLogsRefs) db.reviewLogs],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (conversationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.conversationId,
                                    referencedTable:
                                        $$ReviewCardsTableReferences
                                            ._conversationIdTable(db),
                                    referencedColumn:
                                        $$ReviewCardsTableReferences
                                            ._conversationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (reviewLogsRefs)
                        await $_getPrefetchedData<
                          ReviewCardRow,
                          $ReviewCardsTable,
                          ReviewLogRow
                        >(
                          currentTable: table,
                          referencedTable: $$ReviewCardsTableReferences
                              ._reviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReviewCardsTableReferences(
                                db,
                                table,
                                p0,
                              ).reviewLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cardId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ReviewCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewCardsTable,
      ReviewCardRow,
      $$ReviewCardsTableFilterComposer,
      $$ReviewCardsTableOrderingComposer,
      $$ReviewCardsTableAnnotationComposer,
      $$ReviewCardsTableCreateCompanionBuilder,
      $$ReviewCardsTableUpdateCompanionBuilder,
      (ReviewCardRow, $$ReviewCardsTableReferences),
      ReviewCardRow,
      PrefetchHooks Function({bool conversationId, bool reviewLogsRefs})
    >;
typedef $$LearningPathsTableCreateCompanionBuilder =
    LearningPathsCompanion Function({
      required String id,
      required String goal,
      required String title,
      required String summary,
      Value<UserInterest?> interest,
      required LearningLevel level,
      required DateTime createdAt,
      Value<PracticeLanguage?> practiceLanguage,
      Value<int> rowid,
    });
typedef $$LearningPathsTableUpdateCompanionBuilder =
    LearningPathsCompanion Function({
      Value<String> id,
      Value<String> goal,
      Value<String> title,
      Value<String> summary,
      Value<UserInterest?> interest,
      Value<LearningLevel> level,
      Value<DateTime> createdAt,
      Value<PracticeLanguage?> practiceLanguage,
      Value<int> rowid,
    });

final class $$LearningPathsTableReferences
    extends BaseReferences<_$AppDatabase, $LearningPathsTable, PathRow> {
  $$LearningPathsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PathStepsTable, List<PathStepRow>>
  _pathStepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pathSteps,
    aliasName: 'learning_paths__id__path_steps__path_id',
  );

  $$PathStepsTableProcessedTableManager get pathStepsRefs {
    final manager = $$PathStepsTableTableManager(
      $_db,
      $_db.pathSteps,
    ).filter((f) => f.pathId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pathStepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LearningPathsTableFilterComposer
    extends Composer<_$AppDatabase, $LearningPathsTable> {
  $$LearningPathsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserInterest?, UserInterest, String>
  get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LearningLevel, LearningLevel, String>
  get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PracticeLanguage?, PracticeLanguage, String>
  get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> pathStepsRefs(
    Expression<bool> Function($$PathStepsTableFilterComposer f) f,
  ) {
    final $$PathStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pathSteps,
      getReferencedColumn: (t) => t.pathId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PathStepsTableFilterComposer(
            $db: $db,
            $table: $db.pathSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearningPathsTableOrderingComposer
    extends Composer<_$AppDatabase, $LearningPathsTable> {
  $$LearningPathsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LearningPathsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearningPathsTable> {
  $$LearningPathsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserInterest?, String> get interest =>
      $composableBuilder(column: $table.interest, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearningLevel, String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PracticeLanguage?, String>
  get practiceLanguage => $composableBuilder(
    column: $table.practiceLanguage,
    builder: (column) => column,
  );

  Expression<T> pathStepsRefs<T extends Object>(
    Expression<T> Function($$PathStepsTableAnnotationComposer a) f,
  ) {
    final $$PathStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pathSteps,
      getReferencedColumn: (t) => t.pathId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PathStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.pathSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LearningPathsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearningPathsTable,
          PathRow,
          $$LearningPathsTableFilterComposer,
          $$LearningPathsTableOrderingComposer,
          $$LearningPathsTableAnnotationComposer,
          $$LearningPathsTableCreateCompanionBuilder,
          $$LearningPathsTableUpdateCompanionBuilder,
          (PathRow, $$LearningPathsTableReferences),
          PathRow,
          PrefetchHooks Function({bool pathStepsRefs})
        > {
  $$LearningPathsTableTableManager(_$AppDatabase db, $LearningPathsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearningPathsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearningPathsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearningPathsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<UserInterest?> interest = const Value.absent(),
                Value<LearningLevel> level = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<PracticeLanguage?> practiceLanguage =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearningPathsCompanion(
                id: id,
                goal: goal,
                title: title,
                summary: summary,
                interest: interest,
                level: level,
                createdAt: createdAt,
                practiceLanguage: practiceLanguage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String goal,
                required String title,
                required String summary,
                Value<UserInterest?> interest = const Value.absent(),
                required LearningLevel level,
                required DateTime createdAt,
                Value<PracticeLanguage?> practiceLanguage =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearningPathsCompanion.insert(
                id: id,
                goal: goal,
                title: title,
                summary: summary,
                interest: interest,
                level: level,
                createdAt: createdAt,
                practiceLanguage: practiceLanguage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LearningPathsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pathStepsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pathStepsRefs) db.pathSteps],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pathStepsRefs)
                    await $_getPrefetchedData<
                      PathRow,
                      $LearningPathsTable,
                      PathStepRow
                    >(
                      currentTable: table,
                      referencedTable: $$LearningPathsTableReferences
                          ._pathStepsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LearningPathsTableReferences(
                            db,
                            table,
                            p0,
                          ).pathStepsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.pathId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LearningPathsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearningPathsTable,
      PathRow,
      $$LearningPathsTableFilterComposer,
      $$LearningPathsTableOrderingComposer,
      $$LearningPathsTableAnnotationComposer,
      $$LearningPathsTableCreateCompanionBuilder,
      $$LearningPathsTableUpdateCompanionBuilder,
      (PathRow, $$LearningPathsTableReferences),
      PathRow,
      PrefetchHooks Function({bool pathStepsRefs})
    >;
typedef $$PathStepsTableCreateCompanionBuilder =
    PathStepsCompanion Function({
      required String id,
      required String pathId,
      required int position,
      required String title,
      required String objective,
      Value<String?> conversationId,
      Value<double?> bestScore,
      Value<DateTime?> passedAt,
      Value<int> rowid,
    });
typedef $$PathStepsTableUpdateCompanionBuilder =
    PathStepsCompanion Function({
      Value<String> id,
      Value<String> pathId,
      Value<int> position,
      Value<String> title,
      Value<String> objective,
      Value<String?> conversationId,
      Value<double?> bestScore,
      Value<DateTime?> passedAt,
      Value<int> rowid,
    });

final class $$PathStepsTableReferences
    extends BaseReferences<_$AppDatabase, $PathStepsTable, PathStepRow> {
  $$PathStepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LearningPathsTable _pathIdTable(_$AppDatabase db) =>
      db.learningPaths.createAlias('path_steps__path_id__learning_paths__id');

  $$LearningPathsTableProcessedTableManager get pathId {
    final $_column = $_itemColumn<String>('path_id')!;

    final manager = $$LearningPathsTableTableManager(
      $_db,
      $_db.learningPaths,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pathIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ConversationEntriesTable _conversationIdTable(_$AppDatabase db) => db
      .conversationEntries
      .createAlias('path_steps__conversation_id__conversation_entries__id');

  $$ConversationEntriesTableProcessedTableManager? get conversationId {
    final $_column = $_itemColumn<String>('conversation_id');
    if ($_column == null) return null;
    final manager = $$ConversationEntriesTableTableManager(
      $_db,
      $_db.conversationEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PathStepsTableFilterComposer
    extends Composer<_$AppDatabase, $PathStepsTable> {
  $$PathStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objective => $composableBuilder(
    column: $table.objective,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bestScore => $composableBuilder(
    column: $table.bestScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get passedAt => $composableBuilder(
    column: $table.passedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LearningPathsTableFilterComposer get pathId {
    final $$LearningPathsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pathId,
      referencedTable: $db.learningPaths,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningPathsTableFilterComposer(
            $db: $db,
            $table: $db.learningPaths,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ConversationEntriesTableFilterComposer get conversationId {
    final $$ConversationEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversationEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationEntriesTableFilterComposer(
            $db: $db,
            $table: $db.conversationEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PathStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $PathStepsTable> {
  $$PathStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objective => $composableBuilder(
    column: $table.objective,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bestScore => $composableBuilder(
    column: $table.bestScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get passedAt => $composableBuilder(
    column: $table.passedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LearningPathsTableOrderingComposer get pathId {
    final $$LearningPathsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pathId,
      referencedTable: $db.learningPaths,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningPathsTableOrderingComposer(
            $db: $db,
            $table: $db.learningPaths,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ConversationEntriesTableOrderingComposer get conversationId {
    final $$ConversationEntriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableOrderingComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PathStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PathStepsTable> {
  $$PathStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get objective =>
      $composableBuilder(column: $table.objective, builder: (column) => column);

  GeneratedColumn<double> get bestScore =>
      $composableBuilder(column: $table.bestScore, builder: (column) => column);

  GeneratedColumn<DateTime> get passedAt =>
      $composableBuilder(column: $table.passedAt, builder: (column) => column);

  $$LearningPathsTableAnnotationComposer get pathId {
    final $$LearningPathsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pathId,
      referencedTable: $db.learningPaths,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LearningPathsTableAnnotationComposer(
            $db: $db,
            $table: $db.learningPaths,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ConversationEntriesTableAnnotationComposer get conversationId {
    final $$ConversationEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.conversationEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConversationEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.conversationEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PathStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PathStepsTable,
          PathStepRow,
          $$PathStepsTableFilterComposer,
          $$PathStepsTableOrderingComposer,
          $$PathStepsTableAnnotationComposer,
          $$PathStepsTableCreateCompanionBuilder,
          $$PathStepsTableUpdateCompanionBuilder,
          (PathStepRow, $$PathStepsTableReferences),
          PathStepRow,
          PrefetchHooks Function({bool pathId, bool conversationId})
        > {
  $$PathStepsTableTableManager(_$AppDatabase db, $PathStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PathStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PathStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PathStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> pathId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> objective = const Value.absent(),
                Value<String?> conversationId = const Value.absent(),
                Value<double?> bestScore = const Value.absent(),
                Value<DateTime?> passedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PathStepsCompanion(
                id: id,
                pathId: pathId,
                position: position,
                title: title,
                objective: objective,
                conversationId: conversationId,
                bestScore: bestScore,
                passedAt: passedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String pathId,
                required int position,
                required String title,
                required String objective,
                Value<String?> conversationId = const Value.absent(),
                Value<double?> bestScore = const Value.absent(),
                Value<DateTime?> passedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PathStepsCompanion.insert(
                id: id,
                pathId: pathId,
                position: position,
                title: title,
                objective: objective,
                conversationId: conversationId,
                bestScore: bestScore,
                passedAt: passedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PathStepsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pathId = false, conversationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pathId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pathId,
                                referencedTable: $$PathStepsTableReferences
                                    ._pathIdTable(db),
                                referencedColumn: $$PathStepsTableReferences
                                    ._pathIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (conversationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.conversationId,
                                referencedTable: $$PathStepsTableReferences
                                    ._conversationIdTable(db),
                                referencedColumn: $$PathStepsTableReferences
                                    ._conversationIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PathStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PathStepsTable,
      PathStepRow,
      $$PathStepsTableFilterComposer,
      $$PathStepsTableOrderingComposer,
      $$PathStepsTableAnnotationComposer,
      $$PathStepsTableCreateCompanionBuilder,
      $$PathStepsTableUpdateCompanionBuilder,
      (PathStepRow, $$PathStepsTableReferences),
      PathStepRow,
      PrefetchHooks Function({bool pathId, bool conversationId})
    >;
typedef $$ReviewLogsTableCreateCompanionBuilder =
    ReviewLogsCompanion Function({
      required String id,
      required String cardId,
      Value<ReviewGrade?> grade,
      required DateTime reviewedAt,
      Value<int> rowid,
    });
typedef $$ReviewLogsTableUpdateCompanionBuilder =
    ReviewLogsCompanion Function({
      Value<String> id,
      Value<String> cardId,
      Value<ReviewGrade?> grade,
      Value<DateTime> reviewedAt,
      Value<int> rowid,
    });

final class $$ReviewLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewLogsTable, ReviewLogRow> {
  $$ReviewLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ReviewCardsTable _cardIdTable(_$AppDatabase db) =>
      db.reviewCards.createAlias('review_logs__card_id__review_cards__id');

  $$ReviewCardsTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<String>('card_id')!;

    final manager = $$ReviewCardsTableTableManager(
      $_db,
      $_db.reviewCards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ReviewGrade?, ReviewGrade, String> get grade =>
      $composableBuilder(
        column: $table.grade,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ReviewCardsTableFilterComposer get cardId {
    final $$ReviewCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.reviewCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewCardsTableFilterComposer(
            $db: $db,
            $table: $db.reviewCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReviewCardsTableOrderingComposer get cardId {
    final $$ReviewCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.reviewCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewCardsTableOrderingComposer(
            $db: $db,
            $table: $db.reviewCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewLogsTable> {
  $$ReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReviewGrade?, String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  $$ReviewCardsTableAnnotationComposer get cardId {
    final $$ReviewCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.reviewCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviewCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewLogsTable,
          ReviewLogRow,
          $$ReviewLogsTableFilterComposer,
          $$ReviewLogsTableOrderingComposer,
          $$ReviewLogsTableAnnotationComposer,
          $$ReviewLogsTableCreateCompanionBuilder,
          $$ReviewLogsTableUpdateCompanionBuilder,
          (ReviewLogRow, $$ReviewLogsTableReferences),
          ReviewLogRow,
          PrefetchHooks Function({bool cardId})
        > {
  $$ReviewLogsTableTableManager(_$AppDatabase db, $ReviewLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cardId = const Value.absent(),
                Value<ReviewGrade?> grade = const Value.absent(),
                Value<DateTime> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewLogsCompanion(
                id: id,
                cardId: cardId,
                grade: grade,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cardId,
                Value<ReviewGrade?> grade = const Value.absent(),
                required DateTime reviewedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReviewLogsCompanion.insert(
                id: id,
                cardId: cardId,
                grade: grade,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReviewLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (cardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cardId,
                                referencedTable: $$ReviewLogsTableReferences
                                    ._cardIdTable(db),
                                referencedColumn: $$ReviewLogsTableReferences
                                    ._cardIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReviewLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewLogsTable,
      ReviewLogRow,
      $$ReviewLogsTableFilterComposer,
      $$ReviewLogsTableOrderingComposer,
      $$ReviewLogsTableAnnotationComposer,
      $$ReviewLogsTableCreateCompanionBuilder,
      $$ReviewLogsTableUpdateCompanionBuilder,
      (ReviewLogRow, $$ReviewLogsTableReferences),
      ReviewLogRow,
      PrefetchHooks Function({bool cardId})
    >;
typedef $$CustomTopicsTableCreateCompanionBuilder =
    CustomTopicsCompanion Function({
      required String id,
      required String name,
      required TopicColor color,
      required TopicIcon icon,
      required DateTime createdAt,
      Value<List<String>> starters,
      Value<int> rowid,
    });
typedef $$CustomTopicsTableUpdateCompanionBuilder =
    CustomTopicsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<TopicColor> color,
      Value<TopicIcon> icon,
      Value<DateTime> createdAt,
      Value<List<String>> starters,
      Value<int> rowid,
    });

class $$CustomTopicsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomTopicsTable> {
  $$CustomTopicsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TopicColor, TopicColor, String> get color =>
      $composableBuilder(
        column: $table.color,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<TopicIcon, TopicIcon, String> get icon =>
      $composableBuilder(
        column: $table.icon,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get starters => $composableBuilder(
    column: $table.starters,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$CustomTopicsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomTopicsTable> {
  $$CustomTopicsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get starters => $composableBuilder(
    column: $table.starters,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomTopicsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomTopicsTable> {
  $$CustomTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TopicColor, String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TopicIcon, String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get starters =>
      $composableBuilder(column: $table.starters, builder: (column) => column);
}

class $$CustomTopicsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomTopicsTable,
          CustomTopicRow,
          $$CustomTopicsTableFilterComposer,
          $$CustomTopicsTableOrderingComposer,
          $$CustomTopicsTableAnnotationComposer,
          $$CustomTopicsTableCreateCompanionBuilder,
          $$CustomTopicsTableUpdateCompanionBuilder,
          (
            CustomTopicRow,
            BaseReferences<_$AppDatabase, $CustomTopicsTable, CustomTopicRow>,
          ),
          CustomTopicRow,
          PrefetchHooks Function()
        > {
  $$CustomTopicsTableTableManager(_$AppDatabase db, $CustomTopicsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomTopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<TopicColor> color = const Value.absent(),
                Value<TopicIcon> icon = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<List<String>> starters = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomTopicsCompanion(
                id: id,
                name: name,
                color: color,
                icon: icon,
                createdAt: createdAt,
                starters: starters,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required TopicColor color,
                required TopicIcon icon,
                required DateTime createdAt,
                Value<List<String>> starters = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomTopicsCompanion.insert(
                id: id,
                name: name,
                color: color,
                icon: icon,
                createdAt: createdAt,
                starters: starters,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomTopicsTable,
      CustomTopicRow,
      $$CustomTopicsTableFilterComposer,
      $$CustomTopicsTableOrderingComposer,
      $$CustomTopicsTableAnnotationComposer,
      $$CustomTopicsTableCreateCompanionBuilder,
      $$CustomTopicsTableUpdateCompanionBuilder,
      (
        CustomTopicRow,
        BaseReferences<_$AppDatabase, $CustomTopicsTable, CustomTopicRow>,
      ),
      CustomTopicRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ConversationEntriesTableTableManager get conversationEntries =>
      $$ConversationEntriesTableTableManager(_db, _db.conversationEntries);
  $$ConversationMessagesTableTableManager get conversationMessages =>
      $$ConversationMessagesTableTableManager(_db, _db.conversationMessages);
  $$QuizResultsTableTableManager get quizResults =>
      $$QuizResultsTableTableManager(_db, _db.quizResults);
  $$ReviewCardsTableTableManager get reviewCards =>
      $$ReviewCardsTableTableManager(_db, _db.reviewCards);
  $$LearningPathsTableTableManager get learningPaths =>
      $$LearningPathsTableTableManager(_db, _db.learningPaths);
  $$PathStepsTableTableManager get pathSteps =>
      $$PathStepsTableTableManager(_db, _db.pathSteps);
  $$ReviewLogsTableTableManager get reviewLogs =>
      $$ReviewLogsTableTableManager(_db, _db.reviewLogs);
  $$CustomTopicsTableTableManager get customTopics =>
      $$CustomTopicsTableTableManager(_db, _db.customTopics);
}

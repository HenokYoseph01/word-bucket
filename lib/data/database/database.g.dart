// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $WordsTable extends Words with TableInfo<$WordsTable, SavedWord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneticMeta = const VerificationMeta(
    'phonetic',
  );
  @override
  late final GeneratedColumn<String> phonetic = GeneratedColumn<String>(
    'phonetic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partOfSpeechMeta = const VerificationMeta(
    'partOfSpeech',
  );
  @override
  late final GeneratedColumn<String> partOfSpeech = GeneratedColumn<String>(
    'part_of_speech',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exampleSentenceMeta = const VerificationMeta(
    'exampleSentence',
  );
  @override
  late final GeneratedColumn<String> exampleSentence = GeneratedColumn<String>(
    'example_sentence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewCountMeta = const VerificationMeta(
    'reviewCount',
  );
  @override
  late final GeneratedColumn<int> reviewCount = GeneratedColumn<int>(
    'review_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    word,
    phonetic,
    partOfSpeech,
    definition,
    exampleSentence,
    savedAt,
    reviewCount,
    nextReviewAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'words';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedWord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('phonetic')) {
      context.handle(
        _phoneticMeta,
        phonetic.isAcceptableOrUnknown(data['phonetic']!, _phoneticMeta),
      );
    }
    if (data.containsKey('part_of_speech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['part_of_speech']!,
          _partOfSpeechMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    } else if (isInserting) {
      context.missing(_definitionMeta);
    }
    if (data.containsKey('example_sentence')) {
      context.handle(
        _exampleSentenceMeta,
        exampleSentence.isAcceptableOrUnknown(
          data['example_sentence']!,
          _exampleSentenceMeta,
        ),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    if (data.containsKey('review_count')) {
      context.handle(
        _reviewCountMeta,
        reviewCount.isAcceptableOrUnknown(
          data['review_count']!,
          _reviewCountMeta,
        ),
      );
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {word};
  @override
  SavedWord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedWord(
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      phonetic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phonetic'],
      ),
      partOfSpeech: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_of_speech'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      )!,
      exampleSentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}example_sentence'],
      ),
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
      reviewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_count'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      ),
    );
  }

  @override
  $WordsTable createAlias(String alias) {
    return $WordsTable(attachedDatabase, alias);
  }
}

class SavedWord extends DataClass implements Insertable<SavedWord> {
  final String word;
  final String? phonetic;
  final String partOfSpeech;
  final String definition;
  final String? exampleSentence;
  final DateTime savedAt;
  final int reviewCount;
  final DateTime? nextReviewAt;
  const SavedWord({
    required this.word,
    this.phonetic,
    required this.partOfSpeech,
    required this.definition,
    this.exampleSentence,
    required this.savedAt,
    required this.reviewCount,
    this.nextReviewAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['word'] = Variable<String>(word);
    if (!nullToAbsent || phonetic != null) {
      map['phonetic'] = Variable<String>(phonetic);
    }
    map['part_of_speech'] = Variable<String>(partOfSpeech);
    map['definition'] = Variable<String>(definition);
    if (!nullToAbsent || exampleSentence != null) {
      map['example_sentence'] = Variable<String>(exampleSentence);
    }
    map['saved_at'] = Variable<DateTime>(savedAt);
    map['review_count'] = Variable<int>(reviewCount);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    }
    return map;
  }

  WordsCompanion toCompanion(bool nullToAbsent) {
    return WordsCompanion(
      word: Value(word),
      phonetic: phonetic == null && nullToAbsent
          ? const Value.absent()
          : Value(phonetic),
      partOfSpeech: Value(partOfSpeech),
      definition: Value(definition),
      exampleSentence: exampleSentence == null && nullToAbsent
          ? const Value.absent()
          : Value(exampleSentence),
      savedAt: Value(savedAt),
      reviewCount: Value(reviewCount),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
    );
  }

  factory SavedWord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedWord(
      word: serializer.fromJson<String>(json['word']),
      phonetic: serializer.fromJson<String?>(json['phonetic']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      definition: serializer.fromJson<String>(json['definition']),
      exampleSentence: serializer.fromJson<String?>(json['exampleSentence']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
      reviewCount: serializer.fromJson<int>(json['reviewCount']),
      nextReviewAt: serializer.fromJson<DateTime?>(json['nextReviewAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'word': serializer.toJson<String>(word),
      'phonetic': serializer.toJson<String?>(phonetic),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'definition': serializer.toJson<String>(definition),
      'exampleSentence': serializer.toJson<String?>(exampleSentence),
      'savedAt': serializer.toJson<DateTime>(savedAt),
      'reviewCount': serializer.toJson<int>(reviewCount),
      'nextReviewAt': serializer.toJson<DateTime?>(nextReviewAt),
    };
  }

  SavedWord copyWith({
    String? word,
    Value<String?> phonetic = const Value.absent(),
    String? partOfSpeech,
    String? definition,
    Value<String?> exampleSentence = const Value.absent(),
    DateTime? savedAt,
    int? reviewCount,
    Value<DateTime?> nextReviewAt = const Value.absent(),
  }) => SavedWord(
    word: word ?? this.word,
    phonetic: phonetic.present ? phonetic.value : this.phonetic,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    definition: definition ?? this.definition,
    exampleSentence: exampleSentence.present
        ? exampleSentence.value
        : this.exampleSentence,
    savedAt: savedAt ?? this.savedAt,
    reviewCount: reviewCount ?? this.reviewCount,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
  );
  SavedWord copyWithCompanion(WordsCompanion data) {
    return SavedWord(
      word: data.word.present ? data.word.value : this.word,
      phonetic: data.phonetic.present ? data.phonetic.value : this.phonetic,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      exampleSentence: data.exampleSentence.present
          ? data.exampleSentence.value
          : this.exampleSentence,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
      reviewCount: data.reviewCount.present
          ? data.reviewCount.value
          : this.reviewCount,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedWord(')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('savedAt: $savedAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('nextReviewAt: $nextReviewAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    word,
    phonetic,
    partOfSpeech,
    definition,
    exampleSentence,
    savedAt,
    reviewCount,
    nextReviewAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedWord &&
          other.word == this.word &&
          other.phonetic == this.phonetic &&
          other.partOfSpeech == this.partOfSpeech &&
          other.definition == this.definition &&
          other.exampleSentence == this.exampleSentence &&
          other.savedAt == this.savedAt &&
          other.reviewCount == this.reviewCount &&
          other.nextReviewAt == this.nextReviewAt);
}

class WordsCompanion extends UpdateCompanion<SavedWord> {
  final Value<String> word;
  final Value<String?> phonetic;
  final Value<String> partOfSpeech;
  final Value<String> definition;
  final Value<String?> exampleSentence;
  final Value<DateTime> savedAt;
  final Value<int> reviewCount;
  final Value<DateTime?> nextReviewAt;
  final Value<int> rowid;
  const WordsCompanion({
    this.word = const Value.absent(),
    this.phonetic = const Value.absent(),
    this.partOfSpeech = const Value.absent(),
    this.definition = const Value.absent(),
    this.exampleSentence = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordsCompanion.insert({
    required String word,
    this.phonetic = const Value.absent(),
    required String partOfSpeech,
    required String definition,
    this.exampleSentence = const Value.absent(),
    required DateTime savedAt,
    this.reviewCount = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : word = Value(word),
       partOfSpeech = Value(partOfSpeech),
       definition = Value(definition),
       savedAt = Value(savedAt);
  static Insertable<SavedWord> custom({
    Expression<String>? word,
    Expression<String>? phonetic,
    Expression<String>? partOfSpeech,
    Expression<String>? definition,
    Expression<String>? exampleSentence,
    Expression<DateTime>? savedAt,
    Expression<int>? reviewCount,
    Expression<DateTime>? nextReviewAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (word != null) 'word': word,
      if (phonetic != null) 'phonetic': phonetic,
      if (partOfSpeech != null) 'part_of_speech': partOfSpeech,
      if (definition != null) 'definition': definition,
      if (exampleSentence != null) 'example_sentence': exampleSentence,
      if (savedAt != null) 'saved_at': savedAt,
      if (reviewCount != null) 'review_count': reviewCount,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordsCompanion copyWith({
    Value<String>? word,
    Value<String?>? phonetic,
    Value<String>? partOfSpeech,
    Value<String>? definition,
    Value<String?>? exampleSentence,
    Value<DateTime>? savedAt,
    Value<int>? reviewCount,
    Value<DateTime?>? nextReviewAt,
    Value<int>? rowid,
  }) {
    return WordsCompanion(
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      definition: definition ?? this.definition,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      savedAt: savedAt ?? this.savedAt,
      reviewCount: reviewCount ?? this.reviewCount,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (phonetic.present) {
      map['phonetic'] = Variable<String>(phonetic.value);
    }
    if (partOfSpeech.present) {
      map['part_of_speech'] = Variable<String>(partOfSpeech.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (exampleSentence.present) {
      map['example_sentence'] = Variable<String>(exampleSentence.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (reviewCount.present) {
      map['review_count'] = Variable<int>(reviewCount.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordsCompanion(')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('savedAt: $savedAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewAttemptsTable extends ReviewAttempts
    with TableInfo<$ReviewAttemptsTable, ReviewAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  static const VerificationMeta _rememberedMeta = const VerificationMeta(
    'remembered',
  );
  @override
  late final GeneratedColumn<bool> remembered = GeneratedColumn<bool>(
    'remembered',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remembered" IN (0, 1))',
    ),
  );
  static const VerificationMeta _reviewCountMeta = const VerificationMeta(
    'reviewCount',
  );
  @override
  late final GeneratedColumn<int> reviewCount = GeneratedColumn<int>(
    'review_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meaningIdMeta = const VerificationMeta(
    'meaningId',
  );
  @override
  late final GeneratedColumn<int> meaningId = GeneratedColumn<int>(
    'meaning_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    word,
    reviewedAt,
    remembered,
    reviewCount,
    meaningId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    if (data.containsKey('remembered')) {
      context.handle(
        _rememberedMeta,
        remembered.isAcceptableOrUnknown(data['remembered']!, _rememberedMeta),
      );
    } else if (isInserting) {
      context.missing(_rememberedMeta);
    }
    if (data.containsKey('review_count')) {
      context.handle(
        _reviewCountMeta,
        reviewCount.isAcceptableOrUnknown(
          data['review_count']!,
          _reviewCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewCountMeta);
    }
    if (data.containsKey('meaning_id')) {
      context.handle(
        _meaningIdMeta,
        meaningId.isAcceptableOrUnknown(data['meaning_id']!, _meaningIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      )!,
      remembered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remembered'],
      )!,
      reviewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_count'],
      )!,
      meaningId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meaning_id'],
      ),
    );
  }

  @override
  $ReviewAttemptsTable createAlias(String alias) {
    return $ReviewAttemptsTable(attachedDatabase, alias);
  }
}

class ReviewAttempt extends DataClass implements Insertable<ReviewAttempt> {
  final int id;
  final String word;
  final DateTime reviewedAt;
  final bool remembered;
  final int reviewCount;
  final int? meaningId;
  const ReviewAttempt({
    required this.id,
    required this.word,
    required this.reviewedAt,
    required this.remembered,
    required this.reviewCount,
    this.meaningId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['word'] = Variable<String>(word);
    map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    map['remembered'] = Variable<bool>(remembered);
    map['review_count'] = Variable<int>(reviewCount);
    if (!nullToAbsent || meaningId != null) {
      map['meaning_id'] = Variable<int>(meaningId);
    }
    return map;
  }

  ReviewAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ReviewAttemptsCompanion(
      id: Value(id),
      word: Value(word),
      reviewedAt: Value(reviewedAt),
      remembered: Value(remembered),
      reviewCount: Value(reviewCount),
      meaningId: meaningId == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningId),
    );
  }

  factory ReviewAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewAttempt(
      id: serializer.fromJson<int>(json['id']),
      word: serializer.fromJson<String>(json['word']),
      reviewedAt: serializer.fromJson<DateTime>(json['reviewedAt']),
      remembered: serializer.fromJson<bool>(json['remembered']),
      reviewCount: serializer.fromJson<int>(json['reviewCount']),
      meaningId: serializer.fromJson<int?>(json['meaningId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'word': serializer.toJson<String>(word),
      'reviewedAt': serializer.toJson<DateTime>(reviewedAt),
      'remembered': serializer.toJson<bool>(remembered),
      'reviewCount': serializer.toJson<int>(reviewCount),
      'meaningId': serializer.toJson<int?>(meaningId),
    };
  }

  ReviewAttempt copyWith({
    int? id,
    String? word,
    DateTime? reviewedAt,
    bool? remembered,
    int? reviewCount,
    Value<int?> meaningId = const Value.absent(),
  }) => ReviewAttempt(
    id: id ?? this.id,
    word: word ?? this.word,
    reviewedAt: reviewedAt ?? this.reviewedAt,
    remembered: remembered ?? this.remembered,
    reviewCount: reviewCount ?? this.reviewCount,
    meaningId: meaningId.present ? meaningId.value : this.meaningId,
  );
  ReviewAttempt copyWithCompanion(ReviewAttemptsCompanion data) {
    return ReviewAttempt(
      id: data.id.present ? data.id.value : this.id,
      word: data.word.present ? data.word.value : this.word,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
      remembered: data.remembered.present
          ? data.remembered.value
          : this.remembered,
      reviewCount: data.reviewCount.present
          ? data.reviewCount.value
          : this.reviewCount,
      meaningId: data.meaningId.present ? data.meaningId.value : this.meaningId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewAttempt(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('remembered: $remembered, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('meaningId: $meaningId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, word, reviewedAt, remembered, reviewCount, meaningId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewAttempt &&
          other.id == this.id &&
          other.word == this.word &&
          other.reviewedAt == this.reviewedAt &&
          other.remembered == this.remembered &&
          other.reviewCount == this.reviewCount &&
          other.meaningId == this.meaningId);
}

class ReviewAttemptsCompanion extends UpdateCompanion<ReviewAttempt> {
  final Value<int> id;
  final Value<String> word;
  final Value<DateTime> reviewedAt;
  final Value<bool> remembered;
  final Value<int> reviewCount;
  final Value<int?> meaningId;
  const ReviewAttemptsCompanion({
    this.id = const Value.absent(),
    this.word = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.remembered = const Value.absent(),
    this.reviewCount = const Value.absent(),
    this.meaningId = const Value.absent(),
  });
  ReviewAttemptsCompanion.insert({
    this.id = const Value.absent(),
    required String word,
    required DateTime reviewedAt,
    required bool remembered,
    required int reviewCount,
    this.meaningId = const Value.absent(),
  }) : word = Value(word),
       reviewedAt = Value(reviewedAt),
       remembered = Value(remembered),
       reviewCount = Value(reviewCount);
  static Insertable<ReviewAttempt> custom({
    Expression<int>? id,
    Expression<String>? word,
    Expression<DateTime>? reviewedAt,
    Expression<bool>? remembered,
    Expression<int>? reviewCount,
    Expression<int>? meaningId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (word != null) 'word': word,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (remembered != null) 'remembered': remembered,
      if (reviewCount != null) 'review_count': reviewCount,
      if (meaningId != null) 'meaning_id': meaningId,
    });
  }

  ReviewAttemptsCompanion copyWith({
    Value<int>? id,
    Value<String>? word,
    Value<DateTime>? reviewedAt,
    Value<bool>? remembered,
    Value<int>? reviewCount,
    Value<int?>? meaningId,
  }) {
    return ReviewAttemptsCompanion(
      id: id ?? this.id,
      word: word ?? this.word,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      remembered: remembered ?? this.remembered,
      reviewCount: reviewCount ?? this.reviewCount,
      meaningId: meaningId ?? this.meaningId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
    }
    if (remembered.present) {
      map['remembered'] = Variable<bool>(remembered.value);
    }
    if (reviewCount.present) {
      map['review_count'] = Variable<int>(reviewCount.value);
    }
    if (meaningId.present) {
      map['meaning_id'] = Variable<int>(meaningId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('remembered: $remembered, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('meaningId: $meaningId')
          ..write(')'))
        .toString();
  }
}

class $SavedMeaningsTable extends SavedMeanings
    with TableInfo<$SavedMeaningsTable, SavedMeaning> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedMeaningsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneticMeta = const VerificationMeta(
    'phonetic',
  );
  @override
  late final GeneratedColumn<String> phonetic = GeneratedColumn<String>(
    'phonetic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partOfSpeechMeta = const VerificationMeta(
    'partOfSpeech',
  );
  @override
  late final GeneratedColumn<String> partOfSpeech = GeneratedColumn<String>(
    'part_of_speech',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exampleSentenceMeta = const VerificationMeta(
    'exampleSentence',
  );
  @override
  late final GeneratedColumn<String> exampleSentence = GeneratedColumn<String>(
    'example_sentence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewCountMeta = const VerificationMeta(
    'reviewCount',
  );
  @override
  late final GeneratedColumn<int> reviewCount = GeneratedColumn<int>(
    'review_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    word,
    phonetic,
    partOfSpeech,
    definition,
    exampleSentence,
    savedAt,
    reviewCount,
    nextReviewAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_meanings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedMeaning> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('phonetic')) {
      context.handle(
        _phoneticMeta,
        phonetic.isAcceptableOrUnknown(data['phonetic']!, _phoneticMeta),
      );
    }
    if (data.containsKey('part_of_speech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['part_of_speech']!,
          _partOfSpeechMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    } else if (isInserting) {
      context.missing(_definitionMeta);
    }
    if (data.containsKey('example_sentence')) {
      context.handle(
        _exampleSentenceMeta,
        exampleSentence.isAcceptableOrUnknown(
          data['example_sentence']!,
          _exampleSentenceMeta,
        ),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    if (data.containsKey('review_count')) {
      context.handle(
        _reviewCountMeta,
        reviewCount.isAcceptableOrUnknown(
          data['review_count']!,
          _reviewCountMeta,
        ),
      );
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {word, definition},
  ];
  @override
  SavedMeaning map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedMeaning(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      phonetic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phonetic'],
      ),
      partOfSpeech: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_of_speech'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      )!,
      exampleSentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}example_sentence'],
      ),
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
      reviewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_count'],
      )!,
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      ),
    );
  }

  @override
  $SavedMeaningsTable createAlias(String alias) {
    return $SavedMeaningsTable(attachedDatabase, alias);
  }
}

class SavedMeaning extends DataClass implements Insertable<SavedMeaning> {
  final int id;
  final String word;
  final String? phonetic;
  final String partOfSpeech;
  final String definition;
  final String? exampleSentence;
  final DateTime savedAt;
  final int reviewCount;
  final DateTime? nextReviewAt;
  const SavedMeaning({
    required this.id,
    required this.word,
    this.phonetic,
    required this.partOfSpeech,
    required this.definition,
    this.exampleSentence,
    required this.savedAt,
    required this.reviewCount,
    this.nextReviewAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['word'] = Variable<String>(word);
    if (!nullToAbsent || phonetic != null) {
      map['phonetic'] = Variable<String>(phonetic);
    }
    map['part_of_speech'] = Variable<String>(partOfSpeech);
    map['definition'] = Variable<String>(definition);
    if (!nullToAbsent || exampleSentence != null) {
      map['example_sentence'] = Variable<String>(exampleSentence);
    }
    map['saved_at'] = Variable<DateTime>(savedAt);
    map['review_count'] = Variable<int>(reviewCount);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    }
    return map;
  }

  SavedMeaningsCompanion toCompanion(bool nullToAbsent) {
    return SavedMeaningsCompanion(
      id: Value(id),
      word: Value(word),
      phonetic: phonetic == null && nullToAbsent
          ? const Value.absent()
          : Value(phonetic),
      partOfSpeech: Value(partOfSpeech),
      definition: Value(definition),
      exampleSentence: exampleSentence == null && nullToAbsent
          ? const Value.absent()
          : Value(exampleSentence),
      savedAt: Value(savedAt),
      reviewCount: Value(reviewCount),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
    );
  }

  factory SavedMeaning.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedMeaning(
      id: serializer.fromJson<int>(json['id']),
      word: serializer.fromJson<String>(json['word']),
      phonetic: serializer.fromJson<String?>(json['phonetic']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      definition: serializer.fromJson<String>(json['definition']),
      exampleSentence: serializer.fromJson<String?>(json['exampleSentence']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
      reviewCount: serializer.fromJson<int>(json['reviewCount']),
      nextReviewAt: serializer.fromJson<DateTime?>(json['nextReviewAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'word': serializer.toJson<String>(word),
      'phonetic': serializer.toJson<String?>(phonetic),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'definition': serializer.toJson<String>(definition),
      'exampleSentence': serializer.toJson<String?>(exampleSentence),
      'savedAt': serializer.toJson<DateTime>(savedAt),
      'reviewCount': serializer.toJson<int>(reviewCount),
      'nextReviewAt': serializer.toJson<DateTime?>(nextReviewAt),
    };
  }

  SavedMeaning copyWith({
    int? id,
    String? word,
    Value<String?> phonetic = const Value.absent(),
    String? partOfSpeech,
    String? definition,
    Value<String?> exampleSentence = const Value.absent(),
    DateTime? savedAt,
    int? reviewCount,
    Value<DateTime?> nextReviewAt = const Value.absent(),
  }) => SavedMeaning(
    id: id ?? this.id,
    word: word ?? this.word,
    phonetic: phonetic.present ? phonetic.value : this.phonetic,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    definition: definition ?? this.definition,
    exampleSentence: exampleSentence.present
        ? exampleSentence.value
        : this.exampleSentence,
    savedAt: savedAt ?? this.savedAt,
    reviewCount: reviewCount ?? this.reviewCount,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
  );
  SavedMeaning copyWithCompanion(SavedMeaningsCompanion data) {
    return SavedMeaning(
      id: data.id.present ? data.id.value : this.id,
      word: data.word.present ? data.word.value : this.word,
      phonetic: data.phonetic.present ? data.phonetic.value : this.phonetic,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      exampleSentence: data.exampleSentence.present
          ? data.exampleSentence.value
          : this.exampleSentence,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
      reviewCount: data.reviewCount.present
          ? data.reviewCount.value
          : this.reviewCount,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedMeaning(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('savedAt: $savedAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('nextReviewAt: $nextReviewAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    word,
    phonetic,
    partOfSpeech,
    definition,
    exampleSentence,
    savedAt,
    reviewCount,
    nextReviewAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedMeaning &&
          other.id == this.id &&
          other.word == this.word &&
          other.phonetic == this.phonetic &&
          other.partOfSpeech == this.partOfSpeech &&
          other.definition == this.definition &&
          other.exampleSentence == this.exampleSentence &&
          other.savedAt == this.savedAt &&
          other.reviewCount == this.reviewCount &&
          other.nextReviewAt == this.nextReviewAt);
}

class SavedMeaningsCompanion extends UpdateCompanion<SavedMeaning> {
  final Value<int> id;
  final Value<String> word;
  final Value<String?> phonetic;
  final Value<String> partOfSpeech;
  final Value<String> definition;
  final Value<String?> exampleSentence;
  final Value<DateTime> savedAt;
  final Value<int> reviewCount;
  final Value<DateTime?> nextReviewAt;
  const SavedMeaningsCompanion({
    this.id = const Value.absent(),
    this.word = const Value.absent(),
    this.phonetic = const Value.absent(),
    this.partOfSpeech = const Value.absent(),
    this.definition = const Value.absent(),
    this.exampleSentence = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
  });
  SavedMeaningsCompanion.insert({
    this.id = const Value.absent(),
    required String word,
    this.phonetic = const Value.absent(),
    required String partOfSpeech,
    required String definition,
    this.exampleSentence = const Value.absent(),
    required DateTime savedAt,
    this.reviewCount = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
  }) : word = Value(word),
       partOfSpeech = Value(partOfSpeech),
       definition = Value(definition),
       savedAt = Value(savedAt);
  static Insertable<SavedMeaning> custom({
    Expression<int>? id,
    Expression<String>? word,
    Expression<String>? phonetic,
    Expression<String>? partOfSpeech,
    Expression<String>? definition,
    Expression<String>? exampleSentence,
    Expression<DateTime>? savedAt,
    Expression<int>? reviewCount,
    Expression<DateTime>? nextReviewAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (word != null) 'word': word,
      if (phonetic != null) 'phonetic': phonetic,
      if (partOfSpeech != null) 'part_of_speech': partOfSpeech,
      if (definition != null) 'definition': definition,
      if (exampleSentence != null) 'example_sentence': exampleSentence,
      if (savedAt != null) 'saved_at': savedAt,
      if (reviewCount != null) 'review_count': reviewCount,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
    });
  }

  SavedMeaningsCompanion copyWith({
    Value<int>? id,
    Value<String>? word,
    Value<String?>? phonetic,
    Value<String>? partOfSpeech,
    Value<String>? definition,
    Value<String?>? exampleSentence,
    Value<DateTime>? savedAt,
    Value<int>? reviewCount,
    Value<DateTime?>? nextReviewAt,
  }) {
    return SavedMeaningsCompanion(
      id: id ?? this.id,
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      definition: definition ?? this.definition,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      savedAt: savedAt ?? this.savedAt,
      reviewCount: reviewCount ?? this.reviewCount,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (phonetic.present) {
      map['phonetic'] = Variable<String>(phonetic.value);
    }
    if (partOfSpeech.present) {
      map['part_of_speech'] = Variable<String>(partOfSpeech.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (exampleSentence.present) {
      map['example_sentence'] = Variable<String>(exampleSentence.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (reviewCount.present) {
      map['review_count'] = Variable<int>(reviewCount.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedMeaningsCompanion(')
          ..write('id: $id, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('savedAt: $savedAt, ')
          ..write('reviewCount: $reviewCount, ')
          ..write('nextReviewAt: $nextReviewAt')
          ..write(')'))
        .toString();
  }
}

class $ReadingSessionsTable extends ReadingSessions
    with TableInfo<$ReadingSessionsTable, ReadingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _targetMinutesMeta = const VerificationMeta(
    'targetMinutes',
  );
  @override
  late final GeneratedColumn<int> targetMinutes = GeneratedColumn<int>(
    'target_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _runningSinceMillisMeta =
      const VerificationMeta('runningSinceMillis');
  @override
  late final GeneratedColumn<int> runningSinceMillis = GeneratedColumn<int>(
    'running_since_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMillisMeta = const VerificationMeta(
    'activeMillis',
  );
  @override
  late final GeneratedColumn<int> activeMillis = GeneratedColumn<int>(
    'active_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    targetMinutes,
    startedAt,
    runningSinceMillis,
    activeMillis,
    finishedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('target_minutes')) {
      context.handle(
        _targetMinutesMeta,
        targetMinutes.isAcceptableOrUnknown(
          data['target_minutes']!,
          _targetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetMinutesMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('running_since_millis')) {
      context.handle(
        _runningSinceMillisMeta,
        runningSinceMillis.isAcceptableOrUnknown(
          data['running_since_millis']!,
          _runningSinceMillisMeta,
        ),
      );
    }
    if (data.containsKey('active_millis')) {
      context.handle(
        _activeMillisMeta,
        activeMillis.isAcceptableOrUnknown(
          data['active_millis']!,
          _activeMillisMeta,
        ),
      );
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReadingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      targetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_minutes'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      runningSinceMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}running_since_millis'],
      ),
      activeMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_millis'],
      )!,
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      ),
    );
  }

  @override
  $ReadingSessionsTable createAlias(String alias) {
    return $ReadingSessionsTable(attachedDatabase, alias);
  }
}

class ReadingSession extends DataClass implements Insertable<ReadingSession> {
  final int id;
  final String title;
  final int targetMinutes;
  final DateTime startedAt;
  final int? runningSinceMillis;
  final int activeMillis;
  final DateTime? finishedAt;
  const ReadingSession({
    required this.id,
    required this.title,
    required this.targetMinutes,
    required this.startedAt,
    this.runningSinceMillis,
    required this.activeMillis,
    this.finishedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['target_minutes'] = Variable<int>(targetMinutes);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || runningSinceMillis != null) {
      map['running_since_millis'] = Variable<int>(runningSinceMillis);
    }
    map['active_millis'] = Variable<int>(activeMillis);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    return map;
  }

  ReadingSessionsCompanion toCompanion(bool nullToAbsent) {
    return ReadingSessionsCompanion(
      id: Value(id),
      title: Value(title),
      targetMinutes: Value(targetMinutes),
      startedAt: Value(startedAt),
      runningSinceMillis: runningSinceMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(runningSinceMillis),
      activeMillis: Value(activeMillis),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
    );
  }

  factory ReadingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingSession(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      targetMinutes: serializer.fromJson<int>(json['targetMinutes']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      runningSinceMillis: serializer.fromJson<int?>(json['runningSinceMillis']),
      activeMillis: serializer.fromJson<int>(json['activeMillis']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'targetMinutes': serializer.toJson<int>(targetMinutes),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'runningSinceMillis': serializer.toJson<int?>(runningSinceMillis),
      'activeMillis': serializer.toJson<int>(activeMillis),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
    };
  }

  ReadingSession copyWith({
    int? id,
    String? title,
    int? targetMinutes,
    DateTime? startedAt,
    Value<int?> runningSinceMillis = const Value.absent(),
    int? activeMillis,
    Value<DateTime?> finishedAt = const Value.absent(),
  }) => ReadingSession(
    id: id ?? this.id,
    title: title ?? this.title,
    targetMinutes: targetMinutes ?? this.targetMinutes,
    startedAt: startedAt ?? this.startedAt,
    runningSinceMillis: runningSinceMillis.present
        ? runningSinceMillis.value
        : this.runningSinceMillis,
    activeMillis: activeMillis ?? this.activeMillis,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
  );
  ReadingSession copyWithCompanion(ReadingSessionsCompanion data) {
    return ReadingSession(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      targetMinutes: data.targetMinutes.present
          ? data.targetMinutes.value
          : this.targetMinutes,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      runningSinceMillis: data.runningSinceMillis.present
          ? data.runningSinceMillis.value
          : this.runningSinceMillis,
      activeMillis: data.activeMillis.present
          ? data.activeMillis.value
          : this.activeMillis,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingSession(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('startedAt: $startedAt, ')
          ..write('runningSinceMillis: $runningSinceMillis, ')
          ..write('activeMillis: $activeMillis, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    targetMinutes,
    startedAt,
    runningSinceMillis,
    activeMillis,
    finishedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingSession &&
          other.id == this.id &&
          other.title == this.title &&
          other.targetMinutes == this.targetMinutes &&
          other.startedAt == this.startedAt &&
          other.runningSinceMillis == this.runningSinceMillis &&
          other.activeMillis == this.activeMillis &&
          other.finishedAt == this.finishedAt);
}

class ReadingSessionsCompanion extends UpdateCompanion<ReadingSession> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> targetMinutes;
  final Value<DateTime> startedAt;
  final Value<int?> runningSinceMillis;
  final Value<int> activeMillis;
  final Value<DateTime?> finishedAt;
  const ReadingSessionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.targetMinutes = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.runningSinceMillis = const Value.absent(),
    this.activeMillis = const Value.absent(),
    this.finishedAt = const Value.absent(),
  });
  ReadingSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int targetMinutes,
    required DateTime startedAt,
    this.runningSinceMillis = const Value.absent(),
    this.activeMillis = const Value.absent(),
    this.finishedAt = const Value.absent(),
  }) : title = Value(title),
       targetMinutes = Value(targetMinutes),
       startedAt = Value(startedAt);
  static Insertable<ReadingSession> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? targetMinutes,
    Expression<DateTime>? startedAt,
    Expression<int>? runningSinceMillis,
    Expression<int>? activeMillis,
    Expression<DateTime>? finishedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (targetMinutes != null) 'target_minutes': targetMinutes,
      if (startedAt != null) 'started_at': startedAt,
      if (runningSinceMillis != null)
        'running_since_millis': runningSinceMillis,
      if (activeMillis != null) 'active_millis': activeMillis,
      if (finishedAt != null) 'finished_at': finishedAt,
    });
  }

  ReadingSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? targetMinutes,
    Value<DateTime>? startedAt,
    Value<int?>? runningSinceMillis,
    Value<int>? activeMillis,
    Value<DateTime?>? finishedAt,
  }) {
    return ReadingSessionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      startedAt: startedAt ?? this.startedAt,
      runningSinceMillis: runningSinceMillis ?? this.runningSinceMillis,
      activeMillis: activeMillis ?? this.activeMillis,
      finishedAt: finishedAt ?? this.finishedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (targetMinutes.present) {
      map['target_minutes'] = Variable<int>(targetMinutes.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (runningSinceMillis.present) {
      map['running_since_millis'] = Variable<int>(runningSinceMillis.value);
    }
    if (activeMillis.present) {
      map['active_millis'] = Variable<int>(activeMillis.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('startedAt: $startedAt, ')
          ..write('runningSinceMillis: $runningSinceMillis, ')
          ..write('activeMillis: $activeMillis, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }
}

class $WordEncountersTable extends WordEncounters
    with TableInfo<$WordEncountersTable, WordEncounter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordEncountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES reading_sessions (id)',
    ),
  );
  static const VerificationMeta _meaningIdMeta = const VerificationMeta(
    'meaningId',
  );
  @override
  late final GeneratedColumn<int> meaningId = GeneratedColumn<int>(
    'meaning_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES saved_meanings (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneticMeta = const VerificationMeta(
    'phonetic',
  );
  @override
  late final GeneratedColumn<String> phonetic = GeneratedColumn<String>(
    'phonetic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partOfSpeechMeta = const VerificationMeta(
    'partOfSpeech',
  );
  @override
  late final GeneratedColumn<String> partOfSpeech = GeneratedColumn<String>(
    'part_of_speech',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _definitionMeta = const VerificationMeta(
    'definition',
  );
  @override
  late final GeneratedColumn<String> definition = GeneratedColumn<String>(
    'definition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentenceMeta = const VerificationMeta(
    'sentence',
  );
  @override
  late final GeneratedColumn<String> sentence = GeneratedColumn<String>(
    'sentence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    meaningId,
    word,
    phonetic,
    partOfSpeech,
    definition,
    sentence,
    capturedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_encounters';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordEncounter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('meaning_id')) {
      context.handle(
        _meaningIdMeta,
        meaningId.isAcceptableOrUnknown(data['meaning_id']!, _meaningIdMeta),
      );
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('phonetic')) {
      context.handle(
        _phoneticMeta,
        phonetic.isAcceptableOrUnknown(data['phonetic']!, _phoneticMeta),
      );
    }
    if (data.containsKey('part_of_speech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['part_of_speech']!,
          _partOfSpeechMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('definition')) {
      context.handle(
        _definitionMeta,
        definition.isAcceptableOrUnknown(data['definition']!, _definitionMeta),
      );
    } else if (isInserting) {
      context.missing(_definitionMeta);
    }
    if (data.containsKey('sentence')) {
      context.handle(
        _sentenceMeta,
        sentence.isAcceptableOrUnknown(data['sentence']!, _sentenceMeta),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WordEncounter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordEncounter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      meaningId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meaning_id'],
      ),
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      phonetic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phonetic'],
      ),
      partOfSpeech: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_of_speech'],
      )!,
      definition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}definition'],
      )!,
      sentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence'],
      ),
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
    );
  }

  @override
  $WordEncountersTable createAlias(String alias) {
    return $WordEncountersTable(attachedDatabase, alias);
  }
}

class WordEncounter extends DataClass implements Insertable<WordEncounter> {
  final int id;
  final int sessionId;
  final int? meaningId;
  final String word;
  final String? phonetic;
  final String partOfSpeech;
  final String definition;
  final String? sentence;
  final DateTime capturedAt;
  const WordEncounter({
    required this.id,
    required this.sessionId,
    this.meaningId,
    required this.word,
    this.phonetic,
    required this.partOfSpeech,
    required this.definition,
    this.sentence,
    required this.capturedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    if (!nullToAbsent || meaningId != null) {
      map['meaning_id'] = Variable<int>(meaningId);
    }
    map['word'] = Variable<String>(word);
    if (!nullToAbsent || phonetic != null) {
      map['phonetic'] = Variable<String>(phonetic);
    }
    map['part_of_speech'] = Variable<String>(partOfSpeech);
    map['definition'] = Variable<String>(definition);
    if (!nullToAbsent || sentence != null) {
      map['sentence'] = Variable<String>(sentence);
    }
    map['captured_at'] = Variable<DateTime>(capturedAt);
    return map;
  }

  WordEncountersCompanion toCompanion(bool nullToAbsent) {
    return WordEncountersCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      meaningId: meaningId == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningId),
      word: Value(word),
      phonetic: phonetic == null && nullToAbsent
          ? const Value.absent()
          : Value(phonetic),
      partOfSpeech: Value(partOfSpeech),
      definition: Value(definition),
      sentence: sentence == null && nullToAbsent
          ? const Value.absent()
          : Value(sentence),
      capturedAt: Value(capturedAt),
    );
  }

  factory WordEncounter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordEncounter(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      meaningId: serializer.fromJson<int?>(json['meaningId']),
      word: serializer.fromJson<String>(json['word']),
      phonetic: serializer.fromJson<String?>(json['phonetic']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      definition: serializer.fromJson<String>(json['definition']),
      sentence: serializer.fromJson<String?>(json['sentence']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'meaningId': serializer.toJson<int?>(meaningId),
      'word': serializer.toJson<String>(word),
      'phonetic': serializer.toJson<String?>(phonetic),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'definition': serializer.toJson<String>(definition),
      'sentence': serializer.toJson<String?>(sentence),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
    };
  }

  WordEncounter copyWith({
    int? id,
    int? sessionId,
    Value<int?> meaningId = const Value.absent(),
    String? word,
    Value<String?> phonetic = const Value.absent(),
    String? partOfSpeech,
    String? definition,
    Value<String?> sentence = const Value.absent(),
    DateTime? capturedAt,
  }) => WordEncounter(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    meaningId: meaningId.present ? meaningId.value : this.meaningId,
    word: word ?? this.word,
    phonetic: phonetic.present ? phonetic.value : this.phonetic,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    definition: definition ?? this.definition,
    sentence: sentence.present ? sentence.value : this.sentence,
    capturedAt: capturedAt ?? this.capturedAt,
  );
  WordEncounter copyWithCompanion(WordEncountersCompanion data) {
    return WordEncounter(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      meaningId: data.meaningId.present ? data.meaningId.value : this.meaningId,
      word: data.word.present ? data.word.value : this.word,
      phonetic: data.phonetic.present ? data.phonetic.value : this.phonetic,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      definition: data.definition.present
          ? data.definition.value
          : this.definition,
      sentence: data.sentence.present ? data.sentence.value : this.sentence,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordEncounter(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('meaningId: $meaningId, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('sentence: $sentence, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    meaningId,
    word,
    phonetic,
    partOfSpeech,
    definition,
    sentence,
    capturedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordEncounter &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.meaningId == this.meaningId &&
          other.word == this.word &&
          other.phonetic == this.phonetic &&
          other.partOfSpeech == this.partOfSpeech &&
          other.definition == this.definition &&
          other.sentence == this.sentence &&
          other.capturedAt == this.capturedAt);
}

class WordEncountersCompanion extends UpdateCompanion<WordEncounter> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int?> meaningId;
  final Value<String> word;
  final Value<String?> phonetic;
  final Value<String> partOfSpeech;
  final Value<String> definition;
  final Value<String?> sentence;
  final Value<DateTime> capturedAt;
  const WordEncountersCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.meaningId = const Value.absent(),
    this.word = const Value.absent(),
    this.phonetic = const Value.absent(),
    this.partOfSpeech = const Value.absent(),
    this.definition = const Value.absent(),
    this.sentence = const Value.absent(),
    this.capturedAt = const Value.absent(),
  });
  WordEncountersCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    this.meaningId = const Value.absent(),
    required String word,
    this.phonetic = const Value.absent(),
    required String partOfSpeech,
    required String definition,
    this.sentence = const Value.absent(),
    required DateTime capturedAt,
  }) : sessionId = Value(sessionId),
       word = Value(word),
       partOfSpeech = Value(partOfSpeech),
       definition = Value(definition),
       capturedAt = Value(capturedAt);
  static Insertable<WordEncounter> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? meaningId,
    Expression<String>? word,
    Expression<String>? phonetic,
    Expression<String>? partOfSpeech,
    Expression<String>? definition,
    Expression<String>? sentence,
    Expression<DateTime>? capturedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (meaningId != null) 'meaning_id': meaningId,
      if (word != null) 'word': word,
      if (phonetic != null) 'phonetic': phonetic,
      if (partOfSpeech != null) 'part_of_speech': partOfSpeech,
      if (definition != null) 'definition': definition,
      if (sentence != null) 'sentence': sentence,
      if (capturedAt != null) 'captured_at': capturedAt,
    });
  }

  WordEncountersCompanion copyWith({
    Value<int>? id,
    Value<int>? sessionId,
    Value<int?>? meaningId,
    Value<String>? word,
    Value<String?>? phonetic,
    Value<String>? partOfSpeech,
    Value<String>? definition,
    Value<String?>? sentence,
    Value<DateTime>? capturedAt,
  }) {
    return WordEncountersCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      meaningId: meaningId ?? this.meaningId,
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      definition: definition ?? this.definition,
      sentence: sentence ?? this.sentence,
      capturedAt: capturedAt ?? this.capturedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (meaningId.present) {
      map['meaning_id'] = Variable<int>(meaningId.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (phonetic.present) {
      map['phonetic'] = Variable<String>(phonetic.value);
    }
    if (partOfSpeech.present) {
      map['part_of_speech'] = Variable<String>(partOfSpeech.value);
    }
    if (definition.present) {
      map['definition'] = Variable<String>(definition.value);
    }
    if (sentence.present) {
      map['sentence'] = Variable<String>(sentence.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordEncountersCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('meaningId: $meaningId, ')
          ..write('word: $word, ')
          ..write('phonetic: $phonetic, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('definition: $definition, ')
          ..write('sentence: $sentence, ')
          ..write('capturedAt: $capturedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WordsTable words = $WordsTable(this);
  late final $ReviewAttemptsTable reviewAttempts = $ReviewAttemptsTable(this);
  late final $SavedMeaningsTable savedMeanings = $SavedMeaningsTable(this);
  late final $ReadingSessionsTable readingSessions = $ReadingSessionsTable(
    this,
  );
  late final $WordEncountersTable wordEncounters = $WordEncountersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    words,
    reviewAttempts,
    savedMeanings,
    readingSessions,
    wordEncounters,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'saved_meanings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_encounters', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$WordsTableCreateCompanionBuilder =
    WordsCompanion Function({
      required String word,
      Value<String?> phonetic,
      required String partOfSpeech,
      required String definition,
      Value<String?> exampleSentence,
      required DateTime savedAt,
      Value<int> reviewCount,
      Value<DateTime?> nextReviewAt,
      Value<int> rowid,
    });
typedef $$WordsTableUpdateCompanionBuilder =
    WordsCompanion Function({
      Value<String> word,
      Value<String?> phonetic,
      Value<String> partOfSpeech,
      Value<String> definition,
      Value<String?> exampleSentence,
      Value<DateTime> savedAt,
      Value<int> reviewCount,
      Value<DateTime?> nextReviewAt,
      Value<int> rowid,
    });

class $$WordsTableFilterComposer extends Composer<_$AppDatabase, $WordsTable> {
  $$WordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WordsTable> {
  $$WordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordsTable> {
  $$WordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get phonetic =>
      $composableBuilder(column: $table.phonetic, builder: (column) => column);

  GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);

  GeneratedColumn<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );
}

class $$WordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WordsTable,
          SavedWord,
          $$WordsTableFilterComposer,
          $$WordsTableOrderingComposer,
          $$WordsTableAnnotationComposer,
          $$WordsTableCreateCompanionBuilder,
          $$WordsTableUpdateCompanionBuilder,
          (SavedWord, BaseReferences<_$AppDatabase, $WordsTable, SavedWord>),
          SavedWord,
          PrefetchHooks Function()
        > {
  $$WordsTableTableManager(_$AppDatabase db, $WordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> word = const Value.absent(),
                Value<String?> phonetic = const Value.absent(),
                Value<String> partOfSpeech = const Value.absent(),
                Value<String> definition = const Value.absent(),
                Value<String?> exampleSentence = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordsCompanion(
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                exampleSentence: exampleSentence,
                savedAt: savedAt,
                reviewCount: reviewCount,
                nextReviewAt: nextReviewAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String word,
                Value<String?> phonetic = const Value.absent(),
                required String partOfSpeech,
                required String definition,
                Value<String?> exampleSentence = const Value.absent(),
                required DateTime savedAt,
                Value<int> reviewCount = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordsCompanion.insert(
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                exampleSentence: exampleSentence,
                savedAt: savedAt,
                reviewCount: reviewCount,
                nextReviewAt: nextReviewAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WordsTable,
      SavedWord,
      $$WordsTableFilterComposer,
      $$WordsTableOrderingComposer,
      $$WordsTableAnnotationComposer,
      $$WordsTableCreateCompanionBuilder,
      $$WordsTableUpdateCompanionBuilder,
      (SavedWord, BaseReferences<_$AppDatabase, $WordsTable, SavedWord>),
      SavedWord,
      PrefetchHooks Function()
    >;
typedef $$ReviewAttemptsTableCreateCompanionBuilder =
    ReviewAttemptsCompanion Function({
      Value<int> id,
      required String word,
      required DateTime reviewedAt,
      required bool remembered,
      required int reviewCount,
      Value<int?> meaningId,
    });
typedef $$ReviewAttemptsTableUpdateCompanionBuilder =
    ReviewAttemptsCompanion Function({
      Value<int> id,
      Value<String> word,
      Value<DateTime> reviewedAt,
      Value<bool> remembered,
      Value<int> reviewCount,
      Value<int?> meaningId,
    });

class $$ReviewAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewAttemptsTable> {
  $$ReviewAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remembered => $composableBuilder(
    column: $table.remembered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get meaningId => $composableBuilder(
    column: $table.meaningId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReviewAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewAttemptsTable> {
  $$ReviewAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remembered => $composableBuilder(
    column: $table.remembered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get meaningId => $composableBuilder(
    column: $table.meaningId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReviewAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewAttemptsTable> {
  $$ReviewAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remembered => $composableBuilder(
    column: $table.remembered,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get meaningId =>
      $composableBuilder(column: $table.meaningId, builder: (column) => column);
}

class $$ReviewAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewAttemptsTable,
          ReviewAttempt,
          $$ReviewAttemptsTableFilterComposer,
          $$ReviewAttemptsTableOrderingComposer,
          $$ReviewAttemptsTableAnnotationComposer,
          $$ReviewAttemptsTableCreateCompanionBuilder,
          $$ReviewAttemptsTableUpdateCompanionBuilder,
          (
            ReviewAttempt,
            BaseReferences<_$AppDatabase, $ReviewAttemptsTable, ReviewAttempt>,
          ),
          ReviewAttempt,
          PrefetchHooks Function()
        > {
  $$ReviewAttemptsTableTableManager(
    _$AppDatabase db,
    $ReviewAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> word = const Value.absent(),
                Value<DateTime> reviewedAt = const Value.absent(),
                Value<bool> remembered = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
                Value<int?> meaningId = const Value.absent(),
              }) => ReviewAttemptsCompanion(
                id: id,
                word: word,
                reviewedAt: reviewedAt,
                remembered: remembered,
                reviewCount: reviewCount,
                meaningId: meaningId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String word,
                required DateTime reviewedAt,
                required bool remembered,
                required int reviewCount,
                Value<int?> meaningId = const Value.absent(),
              }) => ReviewAttemptsCompanion.insert(
                id: id,
                word: word,
                reviewedAt: reviewedAt,
                remembered: remembered,
                reviewCount: reviewCount,
                meaningId: meaningId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReviewAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewAttemptsTable,
      ReviewAttempt,
      $$ReviewAttemptsTableFilterComposer,
      $$ReviewAttemptsTableOrderingComposer,
      $$ReviewAttemptsTableAnnotationComposer,
      $$ReviewAttemptsTableCreateCompanionBuilder,
      $$ReviewAttemptsTableUpdateCompanionBuilder,
      (
        ReviewAttempt,
        BaseReferences<_$AppDatabase, $ReviewAttemptsTable, ReviewAttempt>,
      ),
      ReviewAttempt,
      PrefetchHooks Function()
    >;
typedef $$SavedMeaningsTableCreateCompanionBuilder =
    SavedMeaningsCompanion Function({
      Value<int> id,
      required String word,
      Value<String?> phonetic,
      required String partOfSpeech,
      required String definition,
      Value<String?> exampleSentence,
      required DateTime savedAt,
      Value<int> reviewCount,
      Value<DateTime?> nextReviewAt,
    });
typedef $$SavedMeaningsTableUpdateCompanionBuilder =
    SavedMeaningsCompanion Function({
      Value<int> id,
      Value<String> word,
      Value<String?> phonetic,
      Value<String> partOfSpeech,
      Value<String> definition,
      Value<String?> exampleSentence,
      Value<DateTime> savedAt,
      Value<int> reviewCount,
      Value<DateTime?> nextReviewAt,
    });

final class $$SavedMeaningsTableReferences
    extends BaseReferences<_$AppDatabase, $SavedMeaningsTable, SavedMeaning> {
  $$SavedMeaningsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$WordEncountersTable, List<WordEncounter>>
  _wordEncountersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.wordEncounters,
    aliasName: 'saved_meanings__id__word_encounters__meaning_id',
  );

  $$WordEncountersTableProcessedTableManager get wordEncountersRefs {
    final manager = $$WordEncountersTableTableManager(
      $_db,
      $_db.wordEncounters,
    ).filter((f) => f.meaningId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_wordEncountersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SavedMeaningsTableFilterComposer
    extends Composer<_$AppDatabase, $SavedMeaningsTable> {
  $$SavedMeaningsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> wordEncountersRefs(
    Expression<bool> Function($$WordEncountersTableFilterComposer f) f,
  ) {
    final $$WordEncountersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wordEncounters,
      getReferencedColumn: (t) => t.meaningId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WordEncountersTableFilterComposer(
            $db: $db,
            $table: $db.wordEncounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SavedMeaningsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedMeaningsTable> {
  $$SavedMeaningsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedMeaningsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedMeaningsTable> {
  $$SavedMeaningsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get phonetic =>
      $composableBuilder(column: $table.phonetic, builder: (column) => column);

  GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exampleSentence => $composableBuilder(
    column: $table.exampleSentence,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);

  GeneratedColumn<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  Expression<T> wordEncountersRefs<T extends Object>(
    Expression<T> Function($$WordEncountersTableAnnotationComposer a) f,
  ) {
    final $$WordEncountersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wordEncounters,
      getReferencedColumn: (t) => t.meaningId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WordEncountersTableAnnotationComposer(
            $db: $db,
            $table: $db.wordEncounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SavedMeaningsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedMeaningsTable,
          SavedMeaning,
          $$SavedMeaningsTableFilterComposer,
          $$SavedMeaningsTableOrderingComposer,
          $$SavedMeaningsTableAnnotationComposer,
          $$SavedMeaningsTableCreateCompanionBuilder,
          $$SavedMeaningsTableUpdateCompanionBuilder,
          (SavedMeaning, $$SavedMeaningsTableReferences),
          SavedMeaning,
          PrefetchHooks Function({bool wordEncountersRefs})
        > {
  $$SavedMeaningsTableTableManager(_$AppDatabase db, $SavedMeaningsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedMeaningsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedMeaningsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedMeaningsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> word = const Value.absent(),
                Value<String?> phonetic = const Value.absent(),
                Value<String> partOfSpeech = const Value.absent(),
                Value<String> definition = const Value.absent(),
                Value<String?> exampleSentence = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
              }) => SavedMeaningsCompanion(
                id: id,
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                exampleSentence: exampleSentence,
                savedAt: savedAt,
                reviewCount: reviewCount,
                nextReviewAt: nextReviewAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String word,
                Value<String?> phonetic = const Value.absent(),
                required String partOfSpeech,
                required String definition,
                Value<String?> exampleSentence = const Value.absent(),
                required DateTime savedAt,
                Value<int> reviewCount = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
              }) => SavedMeaningsCompanion.insert(
                id: id,
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                exampleSentence: exampleSentence,
                savedAt: savedAt,
                reviewCount: reviewCount,
                nextReviewAt: nextReviewAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SavedMeaningsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({wordEncountersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (wordEncountersRefs) db.wordEncounters,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (wordEncountersRefs)
                    await $_getPrefetchedData<
                      SavedMeaning,
                      $SavedMeaningsTable,
                      WordEncounter
                    >(
                      currentTable: table,
                      referencedTable: $$SavedMeaningsTableReferences
                          ._wordEncountersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SavedMeaningsTableReferences(
                            db,
                            table,
                            p0,
                          ).wordEncountersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.meaningId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SavedMeaningsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedMeaningsTable,
      SavedMeaning,
      $$SavedMeaningsTableFilterComposer,
      $$SavedMeaningsTableOrderingComposer,
      $$SavedMeaningsTableAnnotationComposer,
      $$SavedMeaningsTableCreateCompanionBuilder,
      $$SavedMeaningsTableUpdateCompanionBuilder,
      (SavedMeaning, $$SavedMeaningsTableReferences),
      SavedMeaning,
      PrefetchHooks Function({bool wordEncountersRefs})
    >;
typedef $$ReadingSessionsTableCreateCompanionBuilder =
    ReadingSessionsCompanion Function({
      Value<int> id,
      required String title,
      required int targetMinutes,
      required DateTime startedAt,
      Value<int?> runningSinceMillis,
      Value<int> activeMillis,
      Value<DateTime?> finishedAt,
    });
typedef $$ReadingSessionsTableUpdateCompanionBuilder =
    ReadingSessionsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<int> targetMinutes,
      Value<DateTime> startedAt,
      Value<int?> runningSinceMillis,
      Value<int> activeMillis,
      Value<DateTime?> finishedAt,
    });

final class $$ReadingSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ReadingSessionsTable, ReadingSession> {
  $$ReadingSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$WordEncountersTable, List<WordEncounter>>
  _wordEncountersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.wordEncounters,
    aliasName: 'reading_sessions__id__word_encounters__session_id',
  );

  $$WordEncountersTableProcessedTableManager get wordEncountersRefs {
    final manager = $$WordEncountersTableTableManager(
      $_db,
      $_db.wordEncounters,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_wordEncountersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReadingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ReadingSessionsTable> {
  $$ReadingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runningSinceMillis => $composableBuilder(
    column: $table.runningSinceMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeMillis => $composableBuilder(
    column: $table.activeMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> wordEncountersRefs(
    Expression<bool> Function($$WordEncountersTableFilterComposer f) f,
  ) {
    final $$WordEncountersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wordEncounters,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WordEncountersTableFilterComposer(
            $db: $db,
            $table: $db.wordEncounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReadingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReadingSessionsTable> {
  $$ReadingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runningSinceMillis => $composableBuilder(
    column: $table.runningSinceMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeMillis => $composableBuilder(
    column: $table.activeMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReadingSessionsTable> {
  $$ReadingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get runningSinceMillis => $composableBuilder(
    column: $table.runningSinceMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get activeMillis => $composableBuilder(
    column: $table.activeMillis,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  Expression<T> wordEncountersRefs<T extends Object>(
    Expression<T> Function($$WordEncountersTableAnnotationComposer a) f,
  ) {
    final $$WordEncountersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wordEncounters,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WordEncountersTableAnnotationComposer(
            $db: $db,
            $table: $db.wordEncounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReadingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReadingSessionsTable,
          ReadingSession,
          $$ReadingSessionsTableFilterComposer,
          $$ReadingSessionsTableOrderingComposer,
          $$ReadingSessionsTableAnnotationComposer,
          $$ReadingSessionsTableCreateCompanionBuilder,
          $$ReadingSessionsTableUpdateCompanionBuilder,
          (ReadingSession, $$ReadingSessionsTableReferences),
          ReadingSession,
          PrefetchHooks Function({bool wordEncountersRefs})
        > {
  $$ReadingSessionsTableTableManager(
    _$AppDatabase db,
    $ReadingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadingSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadingSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> targetMinutes = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<int?> runningSinceMillis = const Value.absent(),
                Value<int> activeMillis = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
              }) => ReadingSessionsCompanion(
                id: id,
                title: title,
                targetMinutes: targetMinutes,
                startedAt: startedAt,
                runningSinceMillis: runningSinceMillis,
                activeMillis: activeMillis,
                finishedAt: finishedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int targetMinutes,
                required DateTime startedAt,
                Value<int?> runningSinceMillis = const Value.absent(),
                Value<int> activeMillis = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
              }) => ReadingSessionsCompanion.insert(
                id: id,
                title: title,
                targetMinutes: targetMinutes,
                startedAt: startedAt,
                runningSinceMillis: runningSinceMillis,
                activeMillis: activeMillis,
                finishedAt: finishedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReadingSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({wordEncountersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (wordEncountersRefs) db.wordEncounters,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (wordEncountersRefs)
                    await $_getPrefetchedData<
                      ReadingSession,
                      $ReadingSessionsTable,
                      WordEncounter
                    >(
                      currentTable: table,
                      referencedTable: $$ReadingSessionsTableReferences
                          ._wordEncountersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ReadingSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).wordEncountersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ReadingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReadingSessionsTable,
      ReadingSession,
      $$ReadingSessionsTableFilterComposer,
      $$ReadingSessionsTableOrderingComposer,
      $$ReadingSessionsTableAnnotationComposer,
      $$ReadingSessionsTableCreateCompanionBuilder,
      $$ReadingSessionsTableUpdateCompanionBuilder,
      (ReadingSession, $$ReadingSessionsTableReferences),
      ReadingSession,
      PrefetchHooks Function({bool wordEncountersRefs})
    >;
typedef $$WordEncountersTableCreateCompanionBuilder =
    WordEncountersCompanion Function({
      Value<int> id,
      required int sessionId,
      Value<int?> meaningId,
      required String word,
      Value<String?> phonetic,
      required String partOfSpeech,
      required String definition,
      Value<String?> sentence,
      required DateTime capturedAt,
    });
typedef $$WordEncountersTableUpdateCompanionBuilder =
    WordEncountersCompanion Function({
      Value<int> id,
      Value<int> sessionId,
      Value<int?> meaningId,
      Value<String> word,
      Value<String?> phonetic,
      Value<String> partOfSpeech,
      Value<String> definition,
      Value<String?> sentence,
      Value<DateTime> capturedAt,
    });

final class $$WordEncountersTableReferences
    extends BaseReferences<_$AppDatabase, $WordEncountersTable, WordEncounter> {
  $$WordEncountersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ReadingSessionsTable _sessionIdTable(_$AppDatabase db) => db
      .readingSessions
      .createAlias('word_encounters__session_id__reading_sessions__id');

  $$ReadingSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$ReadingSessionsTableTableManager(
      $_db,
      $_db.readingSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SavedMeaningsTable _meaningIdTable(_$AppDatabase db) => db
      .savedMeanings
      .createAlias('word_encounters__meaning_id__saved_meanings__id');

  $$SavedMeaningsTableProcessedTableManager? get meaningId {
    final $_column = $_itemColumn<int>('meaning_id');
    if ($_column == null) return null;
    final manager = $$SavedMeaningsTableTableManager(
      $_db,
      $_db.savedMeanings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_meaningIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WordEncountersTableFilterComposer
    extends Composer<_$AppDatabase, $WordEncountersTable> {
  $$WordEncountersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sentence => $composableBuilder(
    column: $table.sentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ReadingSessionsTableFilterComposer get sessionId {
    final $$ReadingSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.readingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadingSessionsTableFilterComposer(
            $db: $db,
            $table: $db.readingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SavedMeaningsTableFilterComposer get meaningId {
    final $$SavedMeaningsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meaningId,
      referencedTable: $db.savedMeanings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedMeaningsTableFilterComposer(
            $db: $db,
            $table: $db.savedMeanings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WordEncountersTableOrderingComposer
    extends Composer<_$AppDatabase, $WordEncountersTable> {
  $$WordEncountersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phonetic => $composableBuilder(
    column: $table.phonetic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sentence => $composableBuilder(
    column: $table.sentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReadingSessionsTableOrderingComposer get sessionId {
    final $$ReadingSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.readingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadingSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.readingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SavedMeaningsTableOrderingComposer get meaningId {
    final $$SavedMeaningsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meaningId,
      referencedTable: $db.savedMeanings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedMeaningsTableOrderingComposer(
            $db: $db,
            $table: $db.savedMeanings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WordEncountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordEncountersTable> {
  $$WordEncountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get phonetic =>
      $composableBuilder(column: $table.phonetic, builder: (column) => column);

  GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  GeneratedColumn<String> get definition => $composableBuilder(
    column: $table.definition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sentence =>
      $composableBuilder(column: $table.sentence, builder: (column) => column);

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  $$ReadingSessionsTableAnnotationComposer get sessionId {
    final $$ReadingSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.readingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadingSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.readingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SavedMeaningsTableAnnotationComposer get meaningId {
    final $$SavedMeaningsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.meaningId,
      referencedTable: $db.savedMeanings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedMeaningsTableAnnotationComposer(
            $db: $db,
            $table: $db.savedMeanings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WordEncountersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WordEncountersTable,
          WordEncounter,
          $$WordEncountersTableFilterComposer,
          $$WordEncountersTableOrderingComposer,
          $$WordEncountersTableAnnotationComposer,
          $$WordEncountersTableCreateCompanionBuilder,
          $$WordEncountersTableUpdateCompanionBuilder,
          (WordEncounter, $$WordEncountersTableReferences),
          WordEncounter,
          PrefetchHooks Function({bool sessionId, bool meaningId})
        > {
  $$WordEncountersTableTableManager(
    _$AppDatabase db,
    $WordEncountersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordEncountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordEncountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordEncountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<int?> meaningId = const Value.absent(),
                Value<String> word = const Value.absent(),
                Value<String?> phonetic = const Value.absent(),
                Value<String> partOfSpeech = const Value.absent(),
                Value<String> definition = const Value.absent(),
                Value<String?> sentence = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
              }) => WordEncountersCompanion(
                id: id,
                sessionId: sessionId,
                meaningId: meaningId,
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                sentence: sentence,
                capturedAt: capturedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sessionId,
                Value<int?> meaningId = const Value.absent(),
                required String word,
                Value<String?> phonetic = const Value.absent(),
                required String partOfSpeech,
                required String definition,
                Value<String?> sentence = const Value.absent(),
                required DateTime capturedAt,
              }) => WordEncountersCompanion.insert(
                id: id,
                sessionId: sessionId,
                meaningId: meaningId,
                word: word,
                phonetic: phonetic,
                partOfSpeech: partOfSpeech,
                definition: definition,
                sentence: sentence,
                capturedAt: capturedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WordEncountersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false, meaningId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$WordEncountersTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn:
                                    $$WordEncountersTableReferences
                                        ._sessionIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (meaningId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.meaningId,
                                referencedTable: $$WordEncountersTableReferences
                                    ._meaningIdTable(db),
                                referencedColumn:
                                    $$WordEncountersTableReferences
                                        ._meaningIdTable(db)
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

typedef $$WordEncountersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WordEncountersTable,
      WordEncounter,
      $$WordEncountersTableFilterComposer,
      $$WordEncountersTableOrderingComposer,
      $$WordEncountersTableAnnotationComposer,
      $$WordEncountersTableCreateCompanionBuilder,
      $$WordEncountersTableUpdateCompanionBuilder,
      (WordEncounter, $$WordEncountersTableReferences),
      WordEncounter,
      PrefetchHooks Function({bool sessionId, bool meaningId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WordsTableTableManager get words =>
      $$WordsTableTableManager(_db, _db.words);
  $$ReviewAttemptsTableTableManager get reviewAttempts =>
      $$ReviewAttemptsTableTableManager(_db, _db.reviewAttempts);
  $$SavedMeaningsTableTableManager get savedMeanings =>
      $$SavedMeaningsTableTableManager(_db, _db.savedMeanings);
  $$ReadingSessionsTableTableManager get readingSessions =>
      $$ReadingSessionsTableTableManager(_db, _db.readingSessions);
  $$WordEncountersTableTableManager get wordEncounters =>
      $$WordEncountersTableTableManager(_db, _db.wordEncounters);
}

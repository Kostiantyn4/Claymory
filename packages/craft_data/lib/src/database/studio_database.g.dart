// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'studio_database.dart';

// ignore_for_file: type=lint
class $DesignsTable extends Designs with TableInfo<$DesignsTable, DesignRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DesignsTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referencePhotoIdMeta = const VerificationMeta(
    'referencePhotoId',
  );
  @override
  late final GeneratedColumn<String> referencePhotoId = GeneratedColumn<String>(
    'reference_photo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, referencePhotoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'designs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DesignRow> instance, {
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
    }
    if (data.containsKey('reference_photo_id')) {
      context.handle(
        _referencePhotoIdMeta,
        referencePhotoId.isAcceptableOrUnknown(
          data['reference_photo_id']!,
          _referencePhotoIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DesignRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DesignRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      referencePhotoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_photo_id'],
      ),
    );
  }

  @override
  $DesignsTable createAlias(String alias) {
    return $DesignsTable(attachedDatabase, alias);
  }
}

class DesignRow extends DataClass implements Insertable<DesignRow> {
  final String id;
  final String? name;

  /// Без зовнішнього ключа: інакше дизайн, виріб і фото посилалися б по колу.
  final String? referencePhotoId;
  const DesignRow({required this.id, this.name, this.referencePhotoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || referencePhotoId != null) {
      map['reference_photo_id'] = Variable<String>(referencePhotoId);
    }
    return map;
  }

  DesignsCompanion toCompanion(bool nullToAbsent) {
    return DesignsCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      referencePhotoId: referencePhotoId == null && nullToAbsent
          ? const Value.absent()
          : Value(referencePhotoId),
    );
  }

  factory DesignRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DesignRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      referencePhotoId: serializer.fromJson<String?>(json['referencePhotoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'referencePhotoId': serializer.toJson<String?>(referencePhotoId),
    };
  }

  DesignRow copyWith({
    String? id,
    Value<String?> name = const Value.absent(),
    Value<String?> referencePhotoId = const Value.absent(),
  }) => DesignRow(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    referencePhotoId: referencePhotoId.present
        ? referencePhotoId.value
        : this.referencePhotoId,
  );
  DesignRow copyWithCompanion(DesignsCompanion data) {
    return DesignRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      referencePhotoId: data.referencePhotoId.present
          ? data.referencePhotoId.value
          : this.referencePhotoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DesignRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('referencePhotoId: $referencePhotoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, referencePhotoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DesignRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.referencePhotoId == this.referencePhotoId);
}

class DesignsCompanion extends UpdateCompanion<DesignRow> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String?> referencePhotoId;
  final Value<int> rowid;
  const DesignsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.referencePhotoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DesignsCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.referencePhotoId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<DesignRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? referencePhotoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (referencePhotoId != null) 'reference_photo_id': referencePhotoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DesignsCompanion copyWith({
    Value<String>? id,
    Value<String?>? name,
    Value<String?>? referencePhotoId,
    Value<int>? rowid,
  }) {
    return DesignsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      referencePhotoId: referencePhotoId ?? this.referencePhotoId,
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
    if (referencePhotoId.present) {
      map['reference_photo_id'] = Variable<String>(referencePhotoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DesignsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('referencePhotoId: $referencePhotoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PiecesTable extends Pieces with TableInfo<$PiecesTable, PieceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PiecesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shortCodeMeta = const VerificationMeta(
    'shortCode',
  );
  @override
  late final GeneratedColumn<String> shortCode = GeneratedColumn<String>(
    'short_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  late final GeneratedColumnWithTypeConverter<PieceStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PieceStage>($PiecesTable.$converterstage);
  @override
  late final GeneratedColumnWithTypeConverter<PieceQuality, String> quality =
      GeneratedColumn<String>(
        'quality',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PieceQuality>($PiecesTable.$converterquality);
  static const VerificationMeta _designIdMeta = const VerificationMeta(
    'designId',
  );
  @override
  late final GeneratedColumn<String> designId = GeneratedColumn<String>(
    'design_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES designs (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceMinorMeta = const VerificationMeta(
    'priceMinor',
  );
  @override
  late final GeneratedColumn<int> priceMinor = GeneratedColumn<int>(
    'price_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _soldAtMeta = const VerificationMeta('soldAt');
  @override
  late final GeneratedColumn<DateTime> soldAt = GeneratedColumn<DateTime>(
    'sold_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CalendarDay?, String> focusDay =
      GeneratedColumn<String>(
        'focus_day',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<CalendarDay?>($PiecesTable.$converterfocusDayn);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    shortCode,
    createdAt,
    stage,
    quality,
    designId,
    title,
    priceMinor,
    soldAt,
    focusDay,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pieces';
  @override
  VerificationContext validateIntegrity(
    Insertable<PieceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('short_code')) {
      context.handle(
        _shortCodeMeta,
        shortCode.isAcceptableOrUnknown(data['short_code']!, _shortCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_shortCodeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('design_id')) {
      context.handle(
        _designIdMeta,
        designId.isAcceptableOrUnknown(data['design_id']!, _designIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('price_minor')) {
      context.handle(
        _priceMinorMeta,
        priceMinor.isAcceptableOrUnknown(data['price_minor']!, _priceMinorMeta),
      );
    }
    if (data.containsKey('sold_at')) {
      context.handle(
        _soldAtMeta,
        soldAt.isAcceptableOrUnknown(data['sold_at']!, _soldAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PieceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PieceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      shortCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short_code'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      stage: $PiecesTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
      quality: $PiecesTable.$converterquality.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}quality'],
        )!,
      ),
      designId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}design_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      priceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_minor'],
      ),
      soldAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sold_at'],
      ),
      focusDay: $PiecesTable.$converterfocusDayn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}focus_day'],
        ),
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PiecesTable createAlias(String alias) {
    return $PiecesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PieceStage, String, String> $converterstage =
      const EnumNameConverter<PieceStage>(PieceStage.values);
  static JsonTypeConverter2<PieceQuality, String, String> $converterquality =
      const EnumNameConverter<PieceQuality>(PieceQuality.values);
  static TypeConverter<CalendarDay, String> $converterfocusDay =
      const CalendarDayConverter();
  static TypeConverter<CalendarDay?, String?> $converterfocusDayn =
      NullAwareTypeConverter.wrap($converterfocusDay);
}

class PieceRow extends DataClass implements Insertable<PieceRow> {
  final String id;
  final String shortCode;
  final DateTime createdAt;
  final PieceStage stage;
  final PieceQuality quality;
  final String? designId;
  final String? title;
  final int? priceMinor;
  final DateTime? soldAt;
  final CalendarDay? focusDay;
  final String? notes;
  const PieceRow({
    required this.id,
    required this.shortCode,
    required this.createdAt,
    required this.stage,
    required this.quality,
    this.designId,
    this.title,
    this.priceMinor,
    this.soldAt,
    this.focusDay,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['short_code'] = Variable<String>(shortCode);
    map['created_at'] = Variable<DateTime>(createdAt);
    {
      map['stage'] = Variable<String>(
        $PiecesTable.$converterstage.toSql(stage),
      );
    }
    {
      map['quality'] = Variable<String>(
        $PiecesTable.$converterquality.toSql(quality),
      );
    }
    if (!nullToAbsent || designId != null) {
      map['design_id'] = Variable<String>(designId);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || priceMinor != null) {
      map['price_minor'] = Variable<int>(priceMinor);
    }
    if (!nullToAbsent || soldAt != null) {
      map['sold_at'] = Variable<DateTime>(soldAt);
    }
    if (!nullToAbsent || focusDay != null) {
      map['focus_day'] = Variable<String>(
        $PiecesTable.$converterfocusDayn.toSql(focusDay),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PiecesCompanion toCompanion(bool nullToAbsent) {
    return PiecesCompanion(
      id: Value(id),
      shortCode: Value(shortCode),
      createdAt: Value(createdAt),
      stage: Value(stage),
      quality: Value(quality),
      designId: designId == null && nullToAbsent
          ? const Value.absent()
          : Value(designId),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      priceMinor: priceMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(priceMinor),
      soldAt: soldAt == null && nullToAbsent
          ? const Value.absent()
          : Value(soldAt),
      focusDay: focusDay == null && nullToAbsent
          ? const Value.absent()
          : Value(focusDay),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PieceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PieceRow(
      id: serializer.fromJson<String>(json['id']),
      shortCode: serializer.fromJson<String>(json['shortCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      stage: $PiecesTable.$converterstage.fromJson(
        serializer.fromJson<String>(json['stage']),
      ),
      quality: $PiecesTable.$converterquality.fromJson(
        serializer.fromJson<String>(json['quality']),
      ),
      designId: serializer.fromJson<String?>(json['designId']),
      title: serializer.fromJson<String?>(json['title']),
      priceMinor: serializer.fromJson<int?>(json['priceMinor']),
      soldAt: serializer.fromJson<DateTime?>(json['soldAt']),
      focusDay: serializer.fromJson<CalendarDay?>(json['focusDay']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'shortCode': serializer.toJson<String>(shortCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'stage': serializer.toJson<String>(
        $PiecesTable.$converterstage.toJson(stage),
      ),
      'quality': serializer.toJson<String>(
        $PiecesTable.$converterquality.toJson(quality),
      ),
      'designId': serializer.toJson<String?>(designId),
      'title': serializer.toJson<String?>(title),
      'priceMinor': serializer.toJson<int?>(priceMinor),
      'soldAt': serializer.toJson<DateTime?>(soldAt),
      'focusDay': serializer.toJson<CalendarDay?>(focusDay),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PieceRow copyWith({
    String? id,
    String? shortCode,
    DateTime? createdAt,
    PieceStage? stage,
    PieceQuality? quality,
    Value<String?> designId = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<int?> priceMinor = const Value.absent(),
    Value<DateTime?> soldAt = const Value.absent(),
    Value<CalendarDay?> focusDay = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => PieceRow(
    id: id ?? this.id,
    shortCode: shortCode ?? this.shortCode,
    createdAt: createdAt ?? this.createdAt,
    stage: stage ?? this.stage,
    quality: quality ?? this.quality,
    designId: designId.present ? designId.value : this.designId,
    title: title.present ? title.value : this.title,
    priceMinor: priceMinor.present ? priceMinor.value : this.priceMinor,
    soldAt: soldAt.present ? soldAt.value : this.soldAt,
    focusDay: focusDay.present ? focusDay.value : this.focusDay,
    notes: notes.present ? notes.value : this.notes,
  );
  PieceRow copyWithCompanion(PiecesCompanion data) {
    return PieceRow(
      id: data.id.present ? data.id.value : this.id,
      shortCode: data.shortCode.present ? data.shortCode.value : this.shortCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      stage: data.stage.present ? data.stage.value : this.stage,
      quality: data.quality.present ? data.quality.value : this.quality,
      designId: data.designId.present ? data.designId.value : this.designId,
      title: data.title.present ? data.title.value : this.title,
      priceMinor: data.priceMinor.present
          ? data.priceMinor.value
          : this.priceMinor,
      soldAt: data.soldAt.present ? data.soldAt.value : this.soldAt,
      focusDay: data.focusDay.present ? data.focusDay.value : this.focusDay,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PieceRow(')
          ..write('id: $id, ')
          ..write('shortCode: $shortCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('stage: $stage, ')
          ..write('quality: $quality, ')
          ..write('designId: $designId, ')
          ..write('title: $title, ')
          ..write('priceMinor: $priceMinor, ')
          ..write('soldAt: $soldAt, ')
          ..write('focusDay: $focusDay, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    shortCode,
    createdAt,
    stage,
    quality,
    designId,
    title,
    priceMinor,
    soldAt,
    focusDay,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PieceRow &&
          other.id == this.id &&
          other.shortCode == this.shortCode &&
          other.createdAt == this.createdAt &&
          other.stage == this.stage &&
          other.quality == this.quality &&
          other.designId == this.designId &&
          other.title == this.title &&
          other.priceMinor == this.priceMinor &&
          other.soldAt == this.soldAt &&
          other.focusDay == this.focusDay &&
          other.notes == this.notes);
}

class PiecesCompanion extends UpdateCompanion<PieceRow> {
  final Value<String> id;
  final Value<String> shortCode;
  final Value<DateTime> createdAt;
  final Value<PieceStage> stage;
  final Value<PieceQuality> quality;
  final Value<String?> designId;
  final Value<String?> title;
  final Value<int?> priceMinor;
  final Value<DateTime?> soldAt;
  final Value<CalendarDay?> focusDay;
  final Value<String?> notes;
  final Value<int> rowid;
  const PiecesCompanion({
    this.id = const Value.absent(),
    this.shortCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.stage = const Value.absent(),
    this.quality = const Value.absent(),
    this.designId = const Value.absent(),
    this.title = const Value.absent(),
    this.priceMinor = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.focusDay = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PiecesCompanion.insert({
    required String id,
    required String shortCode,
    required DateTime createdAt,
    required PieceStage stage,
    required PieceQuality quality,
    this.designId = const Value.absent(),
    this.title = const Value.absent(),
    this.priceMinor = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.focusDay = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       shortCode = Value(shortCode),
       createdAt = Value(createdAt),
       stage = Value(stage),
       quality = Value(quality);
  static Insertable<PieceRow> custom({
    Expression<String>? id,
    Expression<String>? shortCode,
    Expression<DateTime>? createdAt,
    Expression<String>? stage,
    Expression<String>? quality,
    Expression<String>? designId,
    Expression<String>? title,
    Expression<int>? priceMinor,
    Expression<DateTime>? soldAt,
    Expression<String>? focusDay,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (shortCode != null) 'short_code': shortCode,
      if (createdAt != null) 'created_at': createdAt,
      if (stage != null) 'stage': stage,
      if (quality != null) 'quality': quality,
      if (designId != null) 'design_id': designId,
      if (title != null) 'title': title,
      if (priceMinor != null) 'price_minor': priceMinor,
      if (soldAt != null) 'sold_at': soldAt,
      if (focusDay != null) 'focus_day': focusDay,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PiecesCompanion copyWith({
    Value<String>? id,
    Value<String>? shortCode,
    Value<DateTime>? createdAt,
    Value<PieceStage>? stage,
    Value<PieceQuality>? quality,
    Value<String?>? designId,
    Value<String?>? title,
    Value<int?>? priceMinor,
    Value<DateTime?>? soldAt,
    Value<CalendarDay?>? focusDay,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return PiecesCompanion(
      id: id ?? this.id,
      shortCode: shortCode ?? this.shortCode,
      createdAt: createdAt ?? this.createdAt,
      stage: stage ?? this.stage,
      quality: quality ?? this.quality,
      designId: designId ?? this.designId,
      title: title ?? this.title,
      priceMinor: priceMinor ?? this.priceMinor,
      soldAt: soldAt ?? this.soldAt,
      focusDay: focusDay ?? this.focusDay,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (shortCode.present) {
      map['short_code'] = Variable<String>(shortCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $PiecesTable.$converterstage.toSql(stage.value),
      );
    }
    if (quality.present) {
      map['quality'] = Variable<String>(
        $PiecesTable.$converterquality.toSql(quality.value),
      );
    }
    if (designId.present) {
      map['design_id'] = Variable<String>(designId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (priceMinor.present) {
      map['price_minor'] = Variable<int>(priceMinor.value);
    }
    if (soldAt.present) {
      map['sold_at'] = Variable<DateTime>(soldAt.value);
    }
    if (focusDay.present) {
      map['focus_day'] = Variable<String>(
        $PiecesTable.$converterfocusDayn.toSql(focusDay.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PiecesCompanion(')
          ..write('id: $id, ')
          ..write('shortCode: $shortCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('stage: $stage, ')
          ..write('quality: $quality, ')
          ..write('designId: $designId, ')
          ..write('title: $title, ')
          ..write('priceMinor: $priceMinor, ')
          ..write('soldAt: $soldAt, ')
          ..write('focusDay: $focusDay, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StageTransitionsTable extends StageTransitions
    with TableInfo<$StageTransitionsTable, StageTransitionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StageTransitionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pieceIdMeta = const VerificationMeta(
    'pieceId',
  );
  @override
  late final GeneratedColumn<String> pieceId = GeneratedColumn<String>(
    'piece_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pieces (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PieceStage, String> fromStage =
      GeneratedColumn<String>(
        'from_stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PieceStage>($StageTransitionsTable.$converterfromStage);
  @override
  late final GeneratedColumnWithTypeConverter<PieceStage, String> toStage =
      GeneratedColumn<String>(
        'to_stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PieceStage>($StageTransitionsTable.$convertertoStage);
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sequence,
    id,
    pieceId,
    fromStage,
    toStage,
    changedAt,
    batchId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stage_transitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StageTransitionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('piece_id')) {
      context.handle(
        _pieceIdMeta,
        pieceId.isAcceptableOrUnknown(data['piece_id']!, _pieceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pieceIdMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sequence};
  @override
  StageTransitionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StageTransitionRow(
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pieceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piece_id'],
      )!,
      fromStage: $StageTransitionsTable.$converterfromStage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}from_stage'],
        )!,
      ),
      toStage: $StageTransitionsTable.$convertertoStage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}to_stage'],
        )!,
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
    );
  }

  @override
  $StageTransitionsTable createAlias(String alias) {
    return $StageTransitionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PieceStage, String, String> $converterfromStage =
      const EnumNameConverter<PieceStage>(PieceStage.values);
  static JsonTypeConverter2<PieceStage, String, String> $convertertoStage =
      const EnumNameConverter<PieceStage>(PieceStage.values);
}

class StageTransitionRow extends DataClass
    implements Insertable<StageTransitionRow> {
  /// Порядок запису. Не залежить від годинника телефона, який можуть
  /// перевести назад.
  final int sequence;
  final String id;
  final String pieceId;
  final PieceStage fromStage;
  final PieceStage toStage;
  final DateTime changedAt;
  final String batchId;
  const StageTransitionRow({
    required this.sequence,
    required this.id,
    required this.pieceId,
    required this.fromStage,
    required this.toStage,
    required this.changedAt,
    required this.batchId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sequence'] = Variable<int>(sequence);
    map['id'] = Variable<String>(id);
    map['piece_id'] = Variable<String>(pieceId);
    {
      map['from_stage'] = Variable<String>(
        $StageTransitionsTable.$converterfromStage.toSql(fromStage),
      );
    }
    {
      map['to_stage'] = Variable<String>(
        $StageTransitionsTable.$convertertoStage.toSql(toStage),
      );
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    map['batch_id'] = Variable<String>(batchId);
    return map;
  }

  StageTransitionsCompanion toCompanion(bool nullToAbsent) {
    return StageTransitionsCompanion(
      sequence: Value(sequence),
      id: Value(id),
      pieceId: Value(pieceId),
      fromStage: Value(fromStage),
      toStage: Value(toStage),
      changedAt: Value(changedAt),
      batchId: Value(batchId),
    );
  }

  factory StageTransitionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StageTransitionRow(
      sequence: serializer.fromJson<int>(json['sequence']),
      id: serializer.fromJson<String>(json['id']),
      pieceId: serializer.fromJson<String>(json['pieceId']),
      fromStage: $StageTransitionsTable.$converterfromStage.fromJson(
        serializer.fromJson<String>(json['fromStage']),
      ),
      toStage: $StageTransitionsTable.$convertertoStage.fromJson(
        serializer.fromJson<String>(json['toStage']),
      ),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
      batchId: serializer.fromJson<String>(json['batchId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sequence': serializer.toJson<int>(sequence),
      'id': serializer.toJson<String>(id),
      'pieceId': serializer.toJson<String>(pieceId),
      'fromStage': serializer.toJson<String>(
        $StageTransitionsTable.$converterfromStage.toJson(fromStage),
      ),
      'toStage': serializer.toJson<String>(
        $StageTransitionsTable.$convertertoStage.toJson(toStage),
      ),
      'changedAt': serializer.toJson<DateTime>(changedAt),
      'batchId': serializer.toJson<String>(batchId),
    };
  }

  StageTransitionRow copyWith({
    int? sequence,
    String? id,
    String? pieceId,
    PieceStage? fromStage,
    PieceStage? toStage,
    DateTime? changedAt,
    String? batchId,
  }) => StageTransitionRow(
    sequence: sequence ?? this.sequence,
    id: id ?? this.id,
    pieceId: pieceId ?? this.pieceId,
    fromStage: fromStage ?? this.fromStage,
    toStage: toStage ?? this.toStage,
    changedAt: changedAt ?? this.changedAt,
    batchId: batchId ?? this.batchId,
  );
  StageTransitionRow copyWithCompanion(StageTransitionsCompanion data) {
    return StageTransitionRow(
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      id: data.id.present ? data.id.value : this.id,
      pieceId: data.pieceId.present ? data.pieceId.value : this.pieceId,
      fromStage: data.fromStage.present ? data.fromStage.value : this.fromStage,
      toStage: data.toStage.present ? data.toStage.value : this.toStage,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StageTransitionRow(')
          ..write('sequence: $sequence, ')
          ..write('id: $id, ')
          ..write('pieceId: $pieceId, ')
          ..write('fromStage: $fromStage, ')
          ..write('toStage: $toStage, ')
          ..write('changedAt: $changedAt, ')
          ..write('batchId: $batchId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sequence,
    id,
    pieceId,
    fromStage,
    toStage,
    changedAt,
    batchId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StageTransitionRow &&
          other.sequence == this.sequence &&
          other.id == this.id &&
          other.pieceId == this.pieceId &&
          other.fromStage == this.fromStage &&
          other.toStage == this.toStage &&
          other.changedAt == this.changedAt &&
          other.batchId == this.batchId);
}

class StageTransitionsCompanion extends UpdateCompanion<StageTransitionRow> {
  final Value<int> sequence;
  final Value<String> id;
  final Value<String> pieceId;
  final Value<PieceStage> fromStage;
  final Value<PieceStage> toStage;
  final Value<DateTime> changedAt;
  final Value<String> batchId;
  const StageTransitionsCompanion({
    this.sequence = const Value.absent(),
    this.id = const Value.absent(),
    this.pieceId = const Value.absent(),
    this.fromStage = const Value.absent(),
    this.toStage = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.batchId = const Value.absent(),
  });
  StageTransitionsCompanion.insert({
    this.sequence = const Value.absent(),
    required String id,
    required String pieceId,
    required PieceStage fromStage,
    required PieceStage toStage,
    required DateTime changedAt,
    required String batchId,
  }) : id = Value(id),
       pieceId = Value(pieceId),
       fromStage = Value(fromStage),
       toStage = Value(toStage),
       changedAt = Value(changedAt),
       batchId = Value(batchId);
  static Insertable<StageTransitionRow> custom({
    Expression<int>? sequence,
    Expression<String>? id,
    Expression<String>? pieceId,
    Expression<String>? fromStage,
    Expression<String>? toStage,
    Expression<DateTime>? changedAt,
    Expression<String>? batchId,
  }) {
    return RawValuesInsertable({
      if (sequence != null) 'sequence': sequence,
      if (id != null) 'id': id,
      if (pieceId != null) 'piece_id': pieceId,
      if (fromStage != null) 'from_stage': fromStage,
      if (toStage != null) 'to_stage': toStage,
      if (changedAt != null) 'changed_at': changedAt,
      if (batchId != null) 'batch_id': batchId,
    });
  }

  StageTransitionsCompanion copyWith({
    Value<int>? sequence,
    Value<String>? id,
    Value<String>? pieceId,
    Value<PieceStage>? fromStage,
    Value<PieceStage>? toStage,
    Value<DateTime>? changedAt,
    Value<String>? batchId,
  }) {
    return StageTransitionsCompanion(
      sequence: sequence ?? this.sequence,
      id: id ?? this.id,
      pieceId: pieceId ?? this.pieceId,
      fromStage: fromStage ?? this.fromStage,
      toStage: toStage ?? this.toStage,
      changedAt: changedAt ?? this.changedAt,
      batchId: batchId ?? this.batchId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pieceId.present) {
      map['piece_id'] = Variable<String>(pieceId.value);
    }
    if (fromStage.present) {
      map['from_stage'] = Variable<String>(
        $StageTransitionsTable.$converterfromStage.toSql(fromStage.value),
      );
    }
    if (toStage.present) {
      map['to_stage'] = Variable<String>(
        $StageTransitionsTable.$convertertoStage.toSql(toStage.value),
      );
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StageTransitionsCompanion(')
          ..write('sequence: $sequence, ')
          ..write('id: $id, ')
          ..write('pieceId: $pieceId, ')
          ..write('fromStage: $fromStage, ')
          ..write('toStage: $toStage, ')
          ..write('changedAt: $changedAt, ')
          ..write('batchId: $batchId')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, OrderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  late final GeneratedColumnWithTypeConverter<OrderState, String> state =
      GeneratedColumn<String>(
        'state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<OrderState>($OrdersTable.$converterstate);
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CalendarDay?, String>
  promisedDay = GeneratedColumn<String>(
    'promised_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<CalendarDay?>($OrdersTable.$converterpromisedDayn);
  static const VerificationMeta _shippingTextMeta = const VerificationMeta(
    'shippingText',
  );
  @override
  late final GeneratedColumn<String> shippingText = GeneratedColumn<String>(
    'shipping_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shippingConfirmedMeta = const VerificationMeta(
    'shippingConfirmed',
  );
  @override
  late final GeneratedColumn<bool> shippingConfirmed = GeneratedColumn<bool>(
    'shipping_confirmed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shipping_confirmed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    state,
    customerName,
    promisedDay,
    shippingText,
    shippingConfirmed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('shipping_text')) {
      context.handle(
        _shippingTextMeta,
        shippingText.isAcceptableOrUnknown(
          data['shipping_text']!,
          _shippingTextMeta,
        ),
      );
    }
    if (data.containsKey('shipping_confirmed')) {
      context.handle(
        _shippingConfirmedMeta,
        shippingConfirmed.isAcceptableOrUnknown(
          data['shipping_confirmed']!,
          _shippingConfirmedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      state: $OrdersTable.$converterstate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}state'],
        )!,
      ),
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      ),
      promisedDay: $OrdersTable.$converterpromisedDayn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}promised_day'],
        ),
      ),
      shippingText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shipping_text'],
      ),
      shippingConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shipping_confirmed'],
      )!,
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<OrderState, String, String> $converterstate =
      const EnumNameConverter<OrderState>(OrderState.values);
  static TypeConverter<CalendarDay, String> $converterpromisedDay =
      const CalendarDayConverter();
  static TypeConverter<CalendarDay?, String?> $converterpromisedDayn =
      NullAwareTypeConverter.wrap($converterpromisedDay);
}

class OrderRow extends DataClass implements Insertable<OrderRow> {
  final String id;
  final DateTime createdAt;
  final OrderState state;
  final String? customerName;
  final CalendarDay? promisedDay;
  final String? shippingText;
  final bool shippingConfirmed;
  const OrderRow({
    required this.id,
    required this.createdAt,
    required this.state,
    this.customerName,
    this.promisedDay,
    this.shippingText,
    required this.shippingConfirmed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    {
      map['state'] = Variable<String>(
        $OrdersTable.$converterstate.toSql(state),
      );
    }
    if (!nullToAbsent || customerName != null) {
      map['customer_name'] = Variable<String>(customerName);
    }
    if (!nullToAbsent || promisedDay != null) {
      map['promised_day'] = Variable<String>(
        $OrdersTable.$converterpromisedDayn.toSql(promisedDay),
      );
    }
    if (!nullToAbsent || shippingText != null) {
      map['shipping_text'] = Variable<String>(shippingText);
    }
    map['shipping_confirmed'] = Variable<bool>(shippingConfirmed);
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      state: Value(state),
      customerName: customerName == null && nullToAbsent
          ? const Value.absent()
          : Value(customerName),
      promisedDay: promisedDay == null && nullToAbsent
          ? const Value.absent()
          : Value(promisedDay),
      shippingText: shippingText == null && nullToAbsent
          ? const Value.absent()
          : Value(shippingText),
      shippingConfirmed: Value(shippingConfirmed),
    );
  }

  factory OrderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      state: $OrdersTable.$converterstate.fromJson(
        serializer.fromJson<String>(json['state']),
      ),
      customerName: serializer.fromJson<String?>(json['customerName']),
      promisedDay: serializer.fromJson<CalendarDay?>(json['promisedDay']),
      shippingText: serializer.fromJson<String?>(json['shippingText']),
      shippingConfirmed: serializer.fromJson<bool>(json['shippingConfirmed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'state': serializer.toJson<String>(
        $OrdersTable.$converterstate.toJson(state),
      ),
      'customerName': serializer.toJson<String?>(customerName),
      'promisedDay': serializer.toJson<CalendarDay?>(promisedDay),
      'shippingText': serializer.toJson<String?>(shippingText),
      'shippingConfirmed': serializer.toJson<bool>(shippingConfirmed),
    };
  }

  OrderRow copyWith({
    String? id,
    DateTime? createdAt,
    OrderState? state,
    Value<String?> customerName = const Value.absent(),
    Value<CalendarDay?> promisedDay = const Value.absent(),
    Value<String?> shippingText = const Value.absent(),
    bool? shippingConfirmed,
  }) => OrderRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    state: state ?? this.state,
    customerName: customerName.present ? customerName.value : this.customerName,
    promisedDay: promisedDay.present ? promisedDay.value : this.promisedDay,
    shippingText: shippingText.present ? shippingText.value : this.shippingText,
    shippingConfirmed: shippingConfirmed ?? this.shippingConfirmed,
  );
  OrderRow copyWithCompanion(OrdersCompanion data) {
    return OrderRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      state: data.state.present ? data.state.value : this.state,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      promisedDay: data.promisedDay.present
          ? data.promisedDay.value
          : this.promisedDay,
      shippingText: data.shippingText.present
          ? data.shippingText.value
          : this.shippingText,
      shippingConfirmed: data.shippingConfirmed.present
          ? data.shippingConfirmed.value
          : this.shippingConfirmed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('state: $state, ')
          ..write('customerName: $customerName, ')
          ..write('promisedDay: $promisedDay, ')
          ..write('shippingText: $shippingText, ')
          ..write('shippingConfirmed: $shippingConfirmed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    state,
    customerName,
    promisedDay,
    shippingText,
    shippingConfirmed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.state == this.state &&
          other.customerName == this.customerName &&
          other.promisedDay == this.promisedDay &&
          other.shippingText == this.shippingText &&
          other.shippingConfirmed == this.shippingConfirmed);
}

class OrdersCompanion extends UpdateCompanion<OrderRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<OrderState> state;
  final Value<String?> customerName;
  final Value<CalendarDay?> promisedDay;
  final Value<String?> shippingText;
  final Value<bool> shippingConfirmed;
  final Value<int> rowid;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.state = const Value.absent(),
    this.customerName = const Value.absent(),
    this.promisedDay = const Value.absent(),
    this.shippingText = const Value.absent(),
    this.shippingConfirmed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required OrderState state,
    this.customerName = const Value.absent(),
    this.promisedDay = const Value.absent(),
    this.shippingText = const Value.absent(),
    this.shippingConfirmed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       state = Value(state);
  static Insertable<OrderRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? state,
    Expression<String>? customerName,
    Expression<String>? promisedDay,
    Expression<String>? shippingText,
    Expression<bool>? shippingConfirmed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (state != null) 'state': state,
      if (customerName != null) 'customer_name': customerName,
      if (promisedDay != null) 'promised_day': promisedDay,
      if (shippingText != null) 'shipping_text': shippingText,
      if (shippingConfirmed != null) 'shipping_confirmed': shippingConfirmed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<OrderState>? state,
    Value<String?>? customerName,
    Value<CalendarDay?>? promisedDay,
    Value<String?>? shippingText,
    Value<bool>? shippingConfirmed,
    Value<int>? rowid,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      state: state ?? this.state,
      customerName: customerName ?? this.customerName,
      promisedDay: promisedDay ?? this.promisedDay,
      shippingText: shippingText ?? this.shippingText,
      shippingConfirmed: shippingConfirmed ?? this.shippingConfirmed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(
        $OrdersTable.$converterstate.toSql(state.value),
      );
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (promisedDay.present) {
      map['promised_day'] = Variable<String>(
        $OrdersTable.$converterpromisedDayn.toSql(promisedDay.value),
      );
    }
    if (shippingText.present) {
      map['shipping_text'] = Variable<String>(shippingText.value);
    }
    if (shippingConfirmed.present) {
      map['shipping_confirmed'] = Variable<bool>(shippingConfirmed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('state: $state, ')
          ..write('customerName: $customerName, ')
          ..write('promisedDay: $promisedDay, ')
          ..write('shippingText: $shippingText, ')
          ..write('shippingConfirmed: $shippingConfirmed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderItemsTable extends OrderItems
    with TableInfo<$OrderItemsTable, OrderItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orders (id)',
    ),
  );
  static const VerificationMeta _pieceIdMeta = const VerificationMeta(
    'pieceId',
  );
  @override
  late final GeneratedColumn<String> pieceId = GeneratedColumn<String>(
    'piece_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES pieces (id)',
    ),
  );
  static const VerificationMeta _wishMeta = const VerificationMeta('wish');
  @override
  late final GeneratedColumn<String> wish = GeneratedColumn<String>(
    'wish',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, orderId, pieceId, wish];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('piece_id')) {
      context.handle(
        _pieceIdMeta,
        pieceId.isAcceptableOrUnknown(data['piece_id']!, _pieceIdMeta),
      );
    }
    if (data.containsKey('wish')) {
      context.handle(
        _wishMeta,
        wish.isAcceptableOrUnknown(data['wish']!, _wishMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      pieceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piece_id'],
      ),
      wish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wish'],
      ),
    );
  }

  @override
  $OrderItemsTable createAlias(String alias) {
    return $OrderItemsTable(attachedDatabase, alias);
  }
}

class OrderItemRow extends DataClass implements Insertable<OrderItemRow> {
  final String id;
  final String orderId;

  /// Рядок із виробом і є бронню, тому один виріб не може бути у двох рядках.
  final String? pieceId;
  final String? wish;
  const OrderItemRow({
    required this.id,
    required this.orderId,
    this.pieceId,
    this.wish,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['order_id'] = Variable<String>(orderId);
    if (!nullToAbsent || pieceId != null) {
      map['piece_id'] = Variable<String>(pieceId);
    }
    if (!nullToAbsent || wish != null) {
      map['wish'] = Variable<String>(wish);
    }
    return map;
  }

  OrderItemsCompanion toCompanion(bool nullToAbsent) {
    return OrderItemsCompanion(
      id: Value(id),
      orderId: Value(orderId),
      pieceId: pieceId == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceId),
      wish: wish == null && nullToAbsent ? const Value.absent() : Value(wish),
    );
  }

  factory OrderItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderItemRow(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String>(json['orderId']),
      pieceId: serializer.fromJson<String?>(json['pieceId']),
      wish: serializer.fromJson<String?>(json['wish']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String>(orderId),
      'pieceId': serializer.toJson<String?>(pieceId),
      'wish': serializer.toJson<String?>(wish),
    };
  }

  OrderItemRow copyWith({
    String? id,
    String? orderId,
    Value<String?> pieceId = const Value.absent(),
    Value<String?> wish = const Value.absent(),
  }) => OrderItemRow(
    id: id ?? this.id,
    orderId: orderId ?? this.orderId,
    pieceId: pieceId.present ? pieceId.value : this.pieceId,
    wish: wish.present ? wish.value : this.wish,
  );
  OrderItemRow copyWithCompanion(OrderItemsCompanion data) {
    return OrderItemRow(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      pieceId: data.pieceId.present ? data.pieceId.value : this.pieceId,
      wish: data.wish.present ? data.wish.value : this.wish,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderItemRow(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pieceId: $pieceId, ')
          ..write('wish: $wish')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, orderId, pieceId, wish);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderItemRow &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.pieceId == this.pieceId &&
          other.wish == this.wish);
}

class OrderItemsCompanion extends UpdateCompanion<OrderItemRow> {
  final Value<String> id;
  final Value<String> orderId;
  final Value<String?> pieceId;
  final Value<String?> wish;
  final Value<int> rowid;
  const OrderItemsCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.pieceId = const Value.absent(),
    this.wish = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderItemsCompanion.insert({
    required String id,
    required String orderId,
    this.pieceId = const Value.absent(),
    this.wish = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orderId = Value(orderId);
  static Insertable<OrderItemRow> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? pieceId,
    Expression<String>? wish,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (pieceId != null) 'piece_id': pieceId,
      if (wish != null) 'wish': wish,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? orderId,
    Value<String?>? pieceId,
    Value<String?>? wish,
    Value<int>? rowid,
  }) {
    return OrderItemsCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      pieceId: pieceId ?? this.pieceId,
      wish: wish ?? this.wish,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (pieceId.present) {
      map['piece_id'] = Variable<String>(pieceId.value);
    }
    if (wish.present) {
      map['wish'] = Variable<String>(wish.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderItemsCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pieceId: $pieceId, ')
          ..write('wish: $wish, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, PhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _pieceIdMeta = const VerificationMeta(
    'pieceId',
  );
  @override
  late final GeneratedColumn<String> pieceId = GeneratedColumn<String>(
    'piece_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pieces (id)',
    ),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orders (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PieceStage?, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<PieceStage?>($PhotosTable.$converterstagen);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    createdAt,
    pieceId,
    orderId,
    stage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('piece_id')) {
      context.handle(
        _pieceIdMeta,
        pieceId.isAcceptableOrUnknown(data['piece_id']!, _pieceIdMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      pieceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piece_id'],
      ),
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      ),
      stage: $PhotosTable.$converterstagen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        ),
      ),
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PieceStage, String, String> $converterstage =
      const EnumNameConverter<PieceStage>(PieceStage.values);
  static JsonTypeConverter2<PieceStage?, String?, String?> $converterstagen =
      JsonTypeConverter2.asNullable($converterstage);
}

class PhotoRow extends DataClass implements Insertable<PhotoRow> {
  final String id;
  final String fileName;
  final DateTime createdAt;
  final String? pieceId;
  final String? orderId;
  final PieceStage? stage;
  const PhotoRow({
    required this.id,
    required this.fileName,
    required this.createdAt,
    this.pieceId,
    this.orderId,
    this.stage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['file_name'] = Variable<String>(fileName);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || pieceId != null) {
      map['piece_id'] = Variable<String>(pieceId);
    }
    if (!nullToAbsent || orderId != null) {
      map['order_id'] = Variable<String>(orderId);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(
        $PhotosTable.$converterstagen.toSql(stage),
      );
    }
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      fileName: Value(fileName),
      createdAt: Value(createdAt),
      pieceId: pieceId == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceId),
      orderId: orderId == null && nullToAbsent
          ? const Value.absent()
          : Value(orderId),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
    );
  }

  factory PhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoRow(
      id: serializer.fromJson<String>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      pieceId: serializer.fromJson<String?>(json['pieceId']),
      orderId: serializer.fromJson<String?>(json['orderId']),
      stage: $PhotosTable.$converterstagen.fromJson(
        serializer.fromJson<String?>(json['stage']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fileName': serializer.toJson<String>(fileName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'pieceId': serializer.toJson<String?>(pieceId),
      'orderId': serializer.toJson<String?>(orderId),
      'stage': serializer.toJson<String?>(
        $PhotosTable.$converterstagen.toJson(stage),
      ),
    };
  }

  PhotoRow copyWith({
    String? id,
    String? fileName,
    DateTime? createdAt,
    Value<String?> pieceId = const Value.absent(),
    Value<String?> orderId = const Value.absent(),
    Value<PieceStage?> stage = const Value.absent(),
  }) => PhotoRow(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    createdAt: createdAt ?? this.createdAt,
    pieceId: pieceId.present ? pieceId.value : this.pieceId,
    orderId: orderId.present ? orderId.value : this.orderId,
    stage: stage.present ? stage.value : this.stage,
  );
  PhotoRow copyWithCompanion(PhotosCompanion data) {
    return PhotoRow(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      pieceId: data.pieceId.present ? data.pieceId.value : this.pieceId,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoRow(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('createdAt: $createdAt, ')
          ..write('pieceId: $pieceId, ')
          ..write('orderId: $orderId, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, fileName, createdAt, pieceId, orderId, stage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoRow &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.createdAt == this.createdAt &&
          other.pieceId == this.pieceId &&
          other.orderId == this.orderId &&
          other.stage == this.stage);
}

class PhotosCompanion extends UpdateCompanion<PhotoRow> {
  final Value<String> id;
  final Value<String> fileName;
  final Value<DateTime> createdAt;
  final Value<String?> pieceId;
  final Value<String?> orderId;
  final Value<PieceStage?> stage;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.pieceId = const Value.absent(),
    this.orderId = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    required String fileName,
    required DateTime createdAt,
    this.pieceId = const Value.absent(),
    this.orderId = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fileName = Value(fileName),
       createdAt = Value(createdAt);
  static Insertable<PhotoRow> custom({
    Expression<String>? id,
    Expression<String>? fileName,
    Expression<DateTime>? createdAt,
    Expression<String>? pieceId,
    Expression<String>? orderId,
    Expression<String>? stage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (createdAt != null) 'created_at': createdAt,
      if (pieceId != null) 'piece_id': pieceId,
      if (orderId != null) 'order_id': orderId,
      if (stage != null) 'stage': stage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? fileName,
    Value<DateTime>? createdAt,
    Value<String?>? pieceId,
    Value<String?>? orderId,
    Value<PieceStage?>? stage,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      createdAt: createdAt ?? this.createdAt,
      pieceId: pieceId ?? this.pieceId,
      orderId: orderId ?? this.orderId,
      stage: stage ?? this.stage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (pieceId.present) {
      map['piece_id'] = Variable<String>(pieceId.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $PhotosTable.$converterstagen.toSql(stage.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('createdAt: $createdAt, ')
          ..write('pieceId: $pieceId, ')
          ..write('orderId: $orderId, ')
          ..write('stage: $stage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IdeasTable extends Ideas with TableInfo<$IdeasTable, IdeaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IdeasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioFileNameMeta = const VerificationMeta(
    'audioFileName',
  );
  @override
  late final GeneratedColumn<String> audioFileName = GeneratedColumn<String>(
    'audio_file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoIdMeta = const VerificationMeta(
    'photoId',
  );
  @override
  late final GeneratedColumn<String> photoId = GeneratedColumn<String>(
    'photo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES photos (id)',
    ),
  );
  static const VerificationMeta _promotedPieceIdMeta = const VerificationMeta(
    'promotedPieceId',
  );
  @override
  late final GeneratedColumn<String> promotedPieceId = GeneratedColumn<String>(
    'promoted_piece_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pieces (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    content,
    audioFileName,
    photoId,
    promotedPieceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ideas';
  @override
  VerificationContext validateIntegrity(
    Insertable<IdeaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('audio_file_name')) {
      context.handle(
        _audioFileNameMeta,
        audioFileName.isAcceptableOrUnknown(
          data['audio_file_name']!,
          _audioFileNameMeta,
        ),
      );
    }
    if (data.containsKey('photo_id')) {
      context.handle(
        _photoIdMeta,
        photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta),
      );
    }
    if (data.containsKey('promoted_piece_id')) {
      context.handle(
        _promotedPieceIdMeta,
        promotedPieceId.isAcceptableOrUnknown(
          data['promoted_piece_id']!,
          _promotedPieceIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IdeaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IdeaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      audioFileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_file_name'],
      ),
      photoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_id'],
      ),
      promotedPieceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}promoted_piece_id'],
      ),
    );
  }

  @override
  $IdeasTable createAlias(String alias) {
    return $IdeasTable(attachedDatabase, alias);
  }
}

class IdeaRow extends DataClass implements Insertable<IdeaRow> {
  final String id;
  final DateTime createdAt;

  /// Текст ідеї. Назва `text` зайнята методом [Table.text].
  final String? content;
  final String? audioFileName;
  final String? photoId;
  final String? promotedPieceId;
  const IdeaRow({
    required this.id,
    required this.createdAt,
    this.content,
    this.audioFileName,
    this.photoId,
    this.promotedPieceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || audioFileName != null) {
      map['audio_file_name'] = Variable<String>(audioFileName);
    }
    if (!nullToAbsent || photoId != null) {
      map['photo_id'] = Variable<String>(photoId);
    }
    if (!nullToAbsent || promotedPieceId != null) {
      map['promoted_piece_id'] = Variable<String>(promotedPieceId);
    }
    return map;
  }

  IdeasCompanion toCompanion(bool nullToAbsent) {
    return IdeasCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      audioFileName: audioFileName == null && nullToAbsent
          ? const Value.absent()
          : Value(audioFileName),
      photoId: photoId == null && nullToAbsent
          ? const Value.absent()
          : Value(photoId),
      promotedPieceId: promotedPieceId == null && nullToAbsent
          ? const Value.absent()
          : Value(promotedPieceId),
    );
  }

  factory IdeaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IdeaRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      content: serializer.fromJson<String?>(json['content']),
      audioFileName: serializer.fromJson<String?>(json['audioFileName']),
      photoId: serializer.fromJson<String?>(json['photoId']),
      promotedPieceId: serializer.fromJson<String?>(json['promotedPieceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'content': serializer.toJson<String?>(content),
      'audioFileName': serializer.toJson<String?>(audioFileName),
      'photoId': serializer.toJson<String?>(photoId),
      'promotedPieceId': serializer.toJson<String?>(promotedPieceId),
    };
  }

  IdeaRow copyWith({
    String? id,
    DateTime? createdAt,
    Value<String?> content = const Value.absent(),
    Value<String?> audioFileName = const Value.absent(),
    Value<String?> photoId = const Value.absent(),
    Value<String?> promotedPieceId = const Value.absent(),
  }) => IdeaRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    content: content.present ? content.value : this.content,
    audioFileName: audioFileName.present
        ? audioFileName.value
        : this.audioFileName,
    photoId: photoId.present ? photoId.value : this.photoId,
    promotedPieceId: promotedPieceId.present
        ? promotedPieceId.value
        : this.promotedPieceId,
  );
  IdeaRow copyWithCompanion(IdeasCompanion data) {
    return IdeaRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      content: data.content.present ? data.content.value : this.content,
      audioFileName: data.audioFileName.present
          ? data.audioFileName.value
          : this.audioFileName,
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
      promotedPieceId: data.promotedPieceId.present
          ? data.promotedPieceId.value
          : this.promotedPieceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IdeaRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('content: $content, ')
          ..write('audioFileName: $audioFileName, ')
          ..write('photoId: $photoId, ')
          ..write('promotedPieceId: $promotedPieceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    content,
    audioFileName,
    photoId,
    promotedPieceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdeaRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.content == this.content &&
          other.audioFileName == this.audioFileName &&
          other.photoId == this.photoId &&
          other.promotedPieceId == this.promotedPieceId);
}

class IdeasCompanion extends UpdateCompanion<IdeaRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<String?> content;
  final Value<String?> audioFileName;
  final Value<String?> photoId;
  final Value<String?> promotedPieceId;
  final Value<int> rowid;
  const IdeasCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.content = const Value.absent(),
    this.audioFileName = const Value.absent(),
    this.photoId = const Value.absent(),
    this.promotedPieceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IdeasCompanion.insert({
    required String id,
    required DateTime createdAt,
    this.content = const Value.absent(),
    this.audioFileName = const Value.absent(),
    this.photoId = const Value.absent(),
    this.promotedPieceId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt);
  static Insertable<IdeaRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? content,
    Expression<String>? audioFileName,
    Expression<String>? photoId,
    Expression<String>? promotedPieceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (content != null) 'content': content,
      if (audioFileName != null) 'audio_file_name': audioFileName,
      if (photoId != null) 'photo_id': photoId,
      if (promotedPieceId != null) 'promoted_piece_id': promotedPieceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IdeasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<String?>? content,
    Value<String?>? audioFileName,
    Value<String?>? photoId,
    Value<String?>? promotedPieceId,
    Value<int>? rowid,
  }) {
    return IdeasCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      content: content ?? this.content,
      audioFileName: audioFileName ?? this.audioFileName,
      photoId: photoId ?? this.photoId,
      promotedPieceId: promotedPieceId ?? this.promotedPieceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (audioFileName.present) {
      map['audio_file_name'] = Variable<String>(audioFileName.value);
    }
    if (photoId.present) {
      map['photo_id'] = Variable<String>(photoId.value);
    }
    if (promotedPieceId.present) {
      map['promoted_piece_id'] = Variable<String>(promotedPieceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IdeasCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('content: $content, ')
          ..write('audioFileName: $audioFileName, ')
          ..write('photoId: $photoId, ')
          ..write('promotedPieceId: $promotedPieceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orders (id)',
    ),
  );
  static const VerificationMeta _pieceIdMeta = const VerificationMeta(
    'pieceId',
  );
  @override
  late final GeneratedColumn<String> pieceId = GeneratedColumn<String>(
    'piece_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pieces (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PieceStage?, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<PieceStage?>($RemindersTable.$converterstagen);
  @override
  late final GeneratedColumnWithTypeConverter<CalendarDay, String> day =
      GeneratedColumn<String>(
        'day',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CalendarDay>($RemindersTable.$converterday);
  @override
  late final GeneratedColumnWithTypeConverter<ReminderWindow, String> window =
      GeneratedColumn<String>(
        'window',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ReminderWindow>($RemindersTable.$converterwindow);
  @override
  late final GeneratedColumnWithTypeConverter<ReminderState, String> state =
      GeneratedColumn<String>(
        'state',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ReminderState>($RemindersTable.$converterstate);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orderId,
    pieceId,
    stage,
    day,
    window,
    state,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    }
    if (data.containsKey('piece_id')) {
      context.handle(
        _pieceIdMeta,
        pieceId.isAcceptableOrUnknown(data['piece_id']!, _pieceIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      ),
      pieceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}piece_id'],
      ),
      stage: $RemindersTable.$converterstagen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        ),
      ),
      day: $RemindersTable.$converterday.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}day'],
        )!,
      ),
      window: $RemindersTable.$converterwindow.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}window'],
        )!,
      ),
      state: $RemindersTable.$converterstate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}state'],
        )!,
      ),
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PieceStage, String, String> $converterstage =
      const EnumNameConverter<PieceStage>(PieceStage.values);
  static JsonTypeConverter2<PieceStage?, String?, String?> $converterstagen =
      JsonTypeConverter2.asNullable($converterstage);
  static TypeConverter<CalendarDay, String> $converterday =
      const CalendarDayConverter();
  static JsonTypeConverter2<ReminderWindow, String, String> $converterwindow =
      const EnumNameConverter<ReminderWindow>(ReminderWindow.values);
  static JsonTypeConverter2<ReminderState, String, String> $converterstate =
      const EnumNameConverter<ReminderState>(ReminderState.values);
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final String id;
  final String? orderId;
  final String? pieceId;
  final PieceStage? stage;
  final CalendarDay day;
  final ReminderWindow window;
  final ReminderState state;
  const ReminderRow({
    required this.id,
    this.orderId,
    this.pieceId,
    this.stage,
    required this.day,
    required this.window,
    required this.state,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || orderId != null) {
      map['order_id'] = Variable<String>(orderId);
    }
    if (!nullToAbsent || pieceId != null) {
      map['piece_id'] = Variable<String>(pieceId);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(
        $RemindersTable.$converterstagen.toSql(stage),
      );
    }
    {
      map['day'] = Variable<String>($RemindersTable.$converterday.toSql(day));
    }
    {
      map['window'] = Variable<String>(
        $RemindersTable.$converterwindow.toSql(window),
      );
    }
    {
      map['state'] = Variable<String>(
        $RemindersTable.$converterstate.toSql(state),
      );
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      orderId: orderId == null && nullToAbsent
          ? const Value.absent()
          : Value(orderId),
      pieceId: pieceId == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceId),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
      day: Value(day),
      window: Value(window),
      state: Value(state),
    );
  }

  factory ReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<String>(json['id']),
      orderId: serializer.fromJson<String?>(json['orderId']),
      pieceId: serializer.fromJson<String?>(json['pieceId']),
      stage: $RemindersTable.$converterstagen.fromJson(
        serializer.fromJson<String?>(json['stage']),
      ),
      day: serializer.fromJson<CalendarDay>(json['day']),
      window: $RemindersTable.$converterwindow.fromJson(
        serializer.fromJson<String>(json['window']),
      ),
      state: $RemindersTable.$converterstate.fromJson(
        serializer.fromJson<String>(json['state']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orderId': serializer.toJson<String?>(orderId),
      'pieceId': serializer.toJson<String?>(pieceId),
      'stage': serializer.toJson<String?>(
        $RemindersTable.$converterstagen.toJson(stage),
      ),
      'day': serializer.toJson<CalendarDay>(day),
      'window': serializer.toJson<String>(
        $RemindersTable.$converterwindow.toJson(window),
      ),
      'state': serializer.toJson<String>(
        $RemindersTable.$converterstate.toJson(state),
      ),
    };
  }

  ReminderRow copyWith({
    String? id,
    Value<String?> orderId = const Value.absent(),
    Value<String?> pieceId = const Value.absent(),
    Value<PieceStage?> stage = const Value.absent(),
    CalendarDay? day,
    ReminderWindow? window,
    ReminderState? state,
  }) => ReminderRow(
    id: id ?? this.id,
    orderId: orderId.present ? orderId.value : this.orderId,
    pieceId: pieceId.present ? pieceId.value : this.pieceId,
    stage: stage.present ? stage.value : this.stage,
    day: day ?? this.day,
    window: window ?? this.window,
    state: state ?? this.state,
  );
  ReminderRow copyWithCompanion(RemindersCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      pieceId: data.pieceId.present ? data.pieceId.value : this.pieceId,
      stage: data.stage.present ? data.stage.value : this.stage,
      day: data.day.present ? data.day.value : this.day,
      window: data.window.present ? data.window.value : this.window,
      state: data.state.present ? data.state.value : this.state,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pieceId: $pieceId, ')
          ..write('stage: $stage, ')
          ..write('day: $day, ')
          ..write('window: $window, ')
          ..write('state: $state')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, orderId, pieceId, stage, day, window, state);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.pieceId == this.pieceId &&
          other.stage == this.stage &&
          other.day == this.day &&
          other.window == this.window &&
          other.state == this.state);
}

class RemindersCompanion extends UpdateCompanion<ReminderRow> {
  final Value<String> id;
  final Value<String?> orderId;
  final Value<String?> pieceId;
  final Value<PieceStage?> stage;
  final Value<CalendarDay> day;
  final Value<ReminderWindow> window;
  final Value<ReminderState> state;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.pieceId = const Value.absent(),
    this.stage = const Value.absent(),
    this.day = const Value.absent(),
    this.window = const Value.absent(),
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String id,
    this.orderId = const Value.absent(),
    this.pieceId = const Value.absent(),
    this.stage = const Value.absent(),
    required CalendarDay day,
    required ReminderWindow window,
    required ReminderState state,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       day = Value(day),
       window = Value(window),
       state = Value(state);
  static Insertable<ReminderRow> custom({
    Expression<String>? id,
    Expression<String>? orderId,
    Expression<String>? pieceId,
    Expression<String>? stage,
    Expression<String>? day,
    Expression<String>? window,
    Expression<String>? state,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (pieceId != null) 'piece_id': pieceId,
      if (stage != null) 'stage': stage,
      if (day != null) 'day': day,
      if (window != null) 'window': window,
      if (state != null) 'state': state,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? id,
    Value<String?>? orderId,
    Value<String?>? pieceId,
    Value<PieceStage?>? stage,
    Value<CalendarDay>? day,
    Value<ReminderWindow>? window,
    Value<ReminderState>? state,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      pieceId: pieceId ?? this.pieceId,
      stage: stage ?? this.stage,
      day: day ?? this.day,
      window: window ?? this.window,
      state: state ?? this.state,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (pieceId.present) {
      map['piece_id'] = Variable<String>(pieceId.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $RemindersTable.$converterstagen.toSql(stage.value),
      );
    }
    if (day.present) {
      map['day'] = Variable<String>(
        $RemindersTable.$converterday.toSql(day.value),
      );
    }
    if (window.present) {
      map['window'] = Variable<String>(
        $RemindersTable.$converterwindow.toSql(window.value),
      );
    }
    if (state.present) {
      map['state'] = Variable<String>(
        $RemindersTable.$converterstate.toSql(state.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('pieceId: $pieceId, ')
          ..write('stage: $stage, ')
          ..write('day: $day, ')
          ..write('window: $window, ')
          ..write('state: $state, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$StudioDatabase extends GeneratedDatabase {
  _$StudioDatabase(QueryExecutor e) : super(e);
  $StudioDatabaseManager get managers => $StudioDatabaseManager(this);
  late final $DesignsTable designs = $DesignsTable(this);
  late final $PiecesTable pieces = $PiecesTable(this);
  late final $StageTransitionsTable stageTransitions = $StageTransitionsTable(
    this,
  );
  late final $OrdersTable orders = $OrdersTable(this);
  late final $OrderItemsTable orderItems = $OrderItemsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $IdeasTable ideas = $IdeasTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final Index piecesStage = Index(
    'pieces_stage',
    'CREATE INDEX pieces_stage ON pieces (stage)',
  );
  late final Index piecesDesign = Index(
    'pieces_design',
    'CREATE INDEX pieces_design ON pieces (design_id)',
  );
  late final Index stageTransitionsBatch = Index(
    'stage_transitions_batch',
    'CREATE INDEX stage_transitions_batch ON stage_transitions (batch_id)',
  );
  late final Index stageTransitionsPiece = Index(
    'stage_transitions_piece',
    'CREATE INDEX stage_transitions_piece ON stage_transitions (piece_id)',
  );
  late final Index ordersState = Index(
    'orders_state',
    'CREATE INDEX orders_state ON orders (state)',
  );
  late final Index orderItemsOrder = Index(
    'order_items_order',
    'CREATE INDEX order_items_order ON order_items (order_id)',
  );
  late final Index photosPiece = Index(
    'photos_piece',
    'CREATE INDEX photos_piece ON photos (piece_id)',
  );
  late final Index photosOrder = Index(
    'photos_order',
    'CREATE INDEX photos_order ON photos (order_id)',
  );
  late final Index remindersOrder = Index(
    'reminders_order',
    'CREATE INDEX reminders_order ON reminders (order_id)',
  );
  late final Index remindersPiece = Index(
    'reminders_piece',
    'CREATE INDEX reminders_piece ON reminders (piece_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    designs,
    pieces,
    stageTransitions,
    orders,
    orderItems,
    photos,
    ideas,
    reminders,
    piecesStage,
    piecesDesign,
    stageTransitionsBatch,
    stageTransitionsPiece,
    ordersState,
    orderItemsOrder,
    photosPiece,
    photosOrder,
    remindersOrder,
    remindersPiece,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$DesignsTableCreateCompanionBuilder =
    DesignsCompanion Function({
      required String id,
      Value<String?> name,
      Value<String?> referencePhotoId,
      Value<int> rowid,
    });
typedef $$DesignsTableUpdateCompanionBuilder =
    DesignsCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String?> referencePhotoId,
      Value<int> rowid,
    });

final class $$DesignsTableReferences
    extends BaseReferences<_$StudioDatabase, $DesignsTable, DesignRow> {
  $$DesignsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PiecesTable, List<PieceRow>> _piecesRefsTable(
    _$StudioDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pieces,
    aliasName: 'designs__id__pieces__design_id',
  );

  $$PiecesTableProcessedTableManager get piecesRefs {
    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.designId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_piecesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DesignsTableFilterComposer
    extends Composer<_$StudioDatabase, $DesignsTable> {
  $$DesignsTableFilterComposer({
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

  ColumnFilters<String> get referencePhotoId => $composableBuilder(
    column: $table.referencePhotoId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> piecesRefs(
    Expression<bool> Function($$PiecesTableFilterComposer f) f,
  ) {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.designId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DesignsTableOrderingComposer
    extends Composer<_$StudioDatabase, $DesignsTable> {
  $$DesignsTableOrderingComposer({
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

  ColumnOrderings<String> get referencePhotoId => $composableBuilder(
    column: $table.referencePhotoId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DesignsTableAnnotationComposer
    extends Composer<_$StudioDatabase, $DesignsTable> {
  $$DesignsTableAnnotationComposer({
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

  GeneratedColumn<String> get referencePhotoId => $composableBuilder(
    column: $table.referencePhotoId,
    builder: (column) => column,
  );

  Expression<T> piecesRefs<T extends Object>(
    Expression<T> Function($$PiecesTableAnnotationComposer a) f,
  ) {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.designId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DesignsTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $DesignsTable,
          DesignRow,
          $$DesignsTableFilterComposer,
          $$DesignsTableOrderingComposer,
          $$DesignsTableAnnotationComposer,
          $$DesignsTableCreateCompanionBuilder,
          $$DesignsTableUpdateCompanionBuilder,
          (DesignRow, $$DesignsTableReferences),
          DesignRow,
          PrefetchHooks Function({bool piecesRefs})
        > {
  $$DesignsTableTableManager(_$StudioDatabase db, $DesignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DesignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DesignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DesignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> referencePhotoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DesignsCompanion(
                id: id,
                name: name,
                referencePhotoId: referencePhotoId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> name = const Value.absent(),
                Value<String?> referencePhotoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DesignsCompanion.insert(
                id: id,
                name: name,
                referencePhotoId: referencePhotoId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DesignsTable, DesignRow>(table),
                  $$DesignsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({piecesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (piecesRefs) db.pieces],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (piecesRefs)
                    await $_getPrefetchedDataByColumns<
                      DesignRow,
                      $DesignsTable,
                      PieceRow,
                      $PiecesTable
                    >(
                      currentTable: table,
                      referencedTable: $$DesignsTableReferences
                          ._piecesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DesignsTableReferences(db, table, p0).piecesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'design_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DesignsTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $DesignsTable,
      DesignRow,
      $$DesignsTableFilterComposer,
      $$DesignsTableOrderingComposer,
      $$DesignsTableAnnotationComposer,
      $$DesignsTableCreateCompanionBuilder,
      $$DesignsTableUpdateCompanionBuilder,
      (DesignRow, $$DesignsTableReferences),
      DesignRow,
      PrefetchHooks Function({bool piecesRefs})
    >;
typedef $$PiecesTableCreateCompanionBuilder =
    PiecesCompanion Function({
      required String id,
      required String shortCode,
      required DateTime createdAt,
      required PieceStage stage,
      required PieceQuality quality,
      Value<String?> designId,
      Value<String?> title,
      Value<int?> priceMinor,
      Value<DateTime?> soldAt,
      Value<CalendarDay?> focusDay,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$PiecesTableUpdateCompanionBuilder =
    PiecesCompanion Function({
      Value<String> id,
      Value<String> shortCode,
      Value<DateTime> createdAt,
      Value<PieceStage> stage,
      Value<PieceQuality> quality,
      Value<String?> designId,
      Value<String?> title,
      Value<int?> priceMinor,
      Value<DateTime?> soldAt,
      Value<CalendarDay?> focusDay,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$PiecesTableReferences
    extends BaseReferences<_$StudioDatabase, $PiecesTable, PieceRow> {
  $$PiecesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DesignsTable _designIdTable(_$StudioDatabase db) =>
      db.designs.createAlias('pieces__design_id__designs__id');

  $$DesignsTableProcessedTableManager? get designId {
    final $_column = $_itemColumn<String>('design_id');
    if ($_column == null) return null;
    final manager = $$DesignsTableTableManager(
      $_db,
      $_db.designs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_designIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$StageTransitionsTable, List<StageTransitionRow>>
  _stageTransitionsRefsTable(_$StudioDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stageTransitions,
        aliasName: 'pieces__id__stage_transitions__piece_id',
      );

  $$StageTransitionsTableProcessedTableManager get stageTransitionsRefs {
    final manager = $$StageTransitionsTableTableManager(
      $_db,
      $_db.stageTransitions,
    ).filter((f) => f.pieceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stageTransitionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrderItemsTable, List<OrderItemRow>>
  _orderItemsRefsTable(_$StudioDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItems,
    aliasName: 'pieces__id__order_items__piece_id',
  );

  $$OrderItemsTableProcessedTableManager get orderItemsRefs {
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.pieceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<PhotoRow>> _photosRefsTable(
    _$StudioDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'pieces__id__photos__piece_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.pieceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$IdeasTable, List<IdeaRow>> _ideasRefsTable(
    _$StudioDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ideas,
    aliasName: 'pieces__id__ideas__promoted_piece_id',
  );

  $$IdeasTableProcessedTableManager get ideasRefs {
    final manager = $$IdeasTableTableManager($_db, $_db.ideas).filter(
      (f) => f.promotedPieceId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_ideasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RemindersTable, List<ReminderRow>>
  _remindersRefsTable(_$StudioDatabase db) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'pieces__id__reminders__piece_id',
  );

  $$RemindersTableProcessedTableManager get remindersRefs {
    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.pieceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PiecesTableFilterComposer
    extends Composer<_$StudioDatabase, $PiecesTable> {
  $$PiecesTableFilterComposer({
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

  ColumnFilters<String> get shortCode => $composableBuilder(
    column: $table.shortCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PieceStage, PieceStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<PieceQuality, PieceQuality, String>
  get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CalendarDay?, CalendarDay, String>
  get focusDay => $composableBuilder(
    column: $table.focusDay,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$DesignsTableFilterComposer get designId {
    final $$DesignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.designId,
      referencedTable: $db.designs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DesignsTableFilterComposer(
            $db: $db,
            $table: $db.designs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> stageTransitionsRefs(
    Expression<bool> Function($$StageTransitionsTableFilterComposer f) f,
  ) {
    final $$StageTransitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stageTransitions,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StageTransitionsTableFilterComposer(
            $db: $db,
            $table: $db.stageTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderItemsRefs(
    Expression<bool> Function($$OrderItemsTableFilterComposer f) f,
  ) {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ideasRefs(
    Expression<bool> Function($$IdeasTableFilterComposer f) f,
  ) {
    final $$IdeasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ideas,
      getReferencedColumn: (t) => t.promotedPieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IdeasTableFilterComposer(
            $db: $db,
            $table: $db.ideas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($$RemindersTableFilterComposer f) f,
  ) {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PiecesTableOrderingComposer
    extends Composer<_$StudioDatabase, $PiecesTable> {
  $$PiecesTableOrderingComposer({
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

  ColumnOrderings<String> get shortCode => $composableBuilder(
    column: $table.shortCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusDay => $composableBuilder(
    column: $table.focusDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$DesignsTableOrderingComposer get designId {
    final $$DesignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.designId,
      referencedTable: $db.designs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DesignsTableOrderingComposer(
            $db: $db,
            $table: $db.designs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PiecesTableAnnotationComposer
    extends Composer<_$StudioDatabase, $PiecesTable> {
  $$PiecesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shortCode =>
      $composableBuilder(column: $table.shortCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceStage, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceQuality, String> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get priceMinor => $composableBuilder(
    column: $table.priceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get soldAt =>
      $composableBuilder(column: $table.soldAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CalendarDay?, String> get focusDay =>
      $composableBuilder(column: $table.focusDay, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$DesignsTableAnnotationComposer get designId {
    final $$DesignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.designId,
      referencedTable: $db.designs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DesignsTableAnnotationComposer(
            $db: $db,
            $table: $db.designs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> stageTransitionsRefs<T extends Object>(
    Expression<T> Function($$StageTransitionsTableAnnotationComposer a) f,
  ) {
    final $$StageTransitionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stageTransitions,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StageTransitionsTableAnnotationComposer(
            $db: $db,
            $table: $db.stageTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> orderItemsRefs<T extends Object>(
    Expression<T> Function($$OrderItemsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ideasRefs<T extends Object>(
    Expression<T> Function($$IdeasTableAnnotationComposer a) f,
  ) {
    final $$IdeasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ideas,
      getReferencedColumn: (t) => t.promotedPieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IdeasTableAnnotationComposer(
            $db: $db,
            $table: $db.ideas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($$RemindersTableAnnotationComposer a) f,
  ) {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.pieceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PiecesTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $PiecesTable,
          PieceRow,
          $$PiecesTableFilterComposer,
          $$PiecesTableOrderingComposer,
          $$PiecesTableAnnotationComposer,
          $$PiecesTableCreateCompanionBuilder,
          $$PiecesTableUpdateCompanionBuilder,
          (PieceRow, $$PiecesTableReferences),
          PieceRow,
          PrefetchHooks Function({
            bool designId,
            bool stageTransitionsRefs,
            bool orderItemsRefs,
            bool photosRefs,
            bool ideasRefs,
            bool remindersRefs,
          })
        > {
  $$PiecesTableTableManager(_$StudioDatabase db, $PiecesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PiecesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PiecesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PiecesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> shortCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<PieceStage> stage = const Value.absent(),
                Value<PieceQuality> quality = const Value.absent(),
                Value<String?> designId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<int?> priceMinor = const Value.absent(),
                Value<DateTime?> soldAt = const Value.absent(),
                Value<CalendarDay?> focusDay = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PiecesCompanion(
                id: id,
                shortCode: shortCode,
                createdAt: createdAt,
                stage: stage,
                quality: quality,
                designId: designId,
                title: title,
                priceMinor: priceMinor,
                soldAt: soldAt,
                focusDay: focusDay,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String shortCode,
                required DateTime createdAt,
                required PieceStage stage,
                required PieceQuality quality,
                Value<String?> designId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<int?> priceMinor = const Value.absent(),
                Value<DateTime?> soldAt = const Value.absent(),
                Value<CalendarDay?> focusDay = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PiecesCompanion.insert(
                id: id,
                shortCode: shortCode,
                createdAt: createdAt,
                stage: stage,
                quality: quality,
                designId: designId,
                title: title,
                priceMinor: priceMinor,
                soldAt: soldAt,
                focusDay: focusDay,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PiecesTable, PieceRow>(table),
                  $$PiecesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                designId = false,
                stageTransitionsRefs = false,
                orderItemsRefs = false,
                photosRefs = false,
                ideasRefs = false,
                remindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stageTransitionsRefs) db.stageTransitions,
                    if (orderItemsRefs) db.orderItems,
                    if (photosRefs) db.photos,
                    if (ideasRefs) db.ideas,
                    if (remindersRefs) db.reminders,
                  ],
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
                        if (designId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.designId,
                                    referencedTable: $$PiecesTableReferences
                                        ._designIdTable(db),
                                    referencedColumn: $$PiecesTableReferences
                                        ._designIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stageTransitionsRefs)
                        await $_getPrefetchedDataByColumns<
                          PieceRow,
                          $PiecesTable,
                          StageTransitionRow,
                          $StageTransitionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PiecesTableReferences
                              ._stageTransitionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PiecesTableReferences(
                                db,
                                table,
                                p0,
                              ).stageTransitionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'piece_id',
                          typedResults: items,
                        ),
                      if (orderItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          PieceRow,
                          $PiecesTable,
                          OrderItemRow,
                          $OrderItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PiecesTableReferences
                              ._orderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PiecesTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'piece_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          PieceRow,
                          $PiecesTable,
                          PhotoRow,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$PiecesTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PiecesTableReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'piece_id',
                          typedResults: items,
                        ),
                      if (ideasRefs)
                        await $_getPrefetchedDataByColumns<
                          PieceRow,
                          $PiecesTable,
                          IdeaRow,
                          $IdeasTable
                        >(
                          currentTable: table,
                          referencedTable: $$PiecesTableReferences
                              ._ideasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PiecesTableReferences(db, table, p0).ideasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'promoted_piece_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          PieceRow,
                          $PiecesTable,
                          ReminderRow,
                          $RemindersTable
                        >(
                          currentTable: table,
                          referencedTable: $$PiecesTableReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PiecesTableReferences(
                                db,
                                table,
                                p0,
                              ).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'piece_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PiecesTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $PiecesTable,
      PieceRow,
      $$PiecesTableFilterComposer,
      $$PiecesTableOrderingComposer,
      $$PiecesTableAnnotationComposer,
      $$PiecesTableCreateCompanionBuilder,
      $$PiecesTableUpdateCompanionBuilder,
      (PieceRow, $$PiecesTableReferences),
      PieceRow,
      PrefetchHooks Function({
        bool designId,
        bool stageTransitionsRefs,
        bool orderItemsRefs,
        bool photosRefs,
        bool ideasRefs,
        bool remindersRefs,
      })
    >;
typedef $$StageTransitionsTableCreateCompanionBuilder =
    StageTransitionsCompanion Function({
      Value<int> sequence,
      required String id,
      required String pieceId,
      required PieceStage fromStage,
      required PieceStage toStage,
      required DateTime changedAt,
      required String batchId,
    });
typedef $$StageTransitionsTableUpdateCompanionBuilder =
    StageTransitionsCompanion Function({
      Value<int> sequence,
      Value<String> id,
      Value<String> pieceId,
      Value<PieceStage> fromStage,
      Value<PieceStage> toStage,
      Value<DateTime> changedAt,
      Value<String> batchId,
    });

final class $$StageTransitionsTableReferences
    extends
        BaseReferences<
          _$StudioDatabase,
          $StageTransitionsTable,
          StageTransitionRow
        > {
  $$StageTransitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PiecesTable _pieceIdTable(_$StudioDatabase db) =>
      db.pieces.createAlias('stage_transitions__piece_id__pieces__id');

  $$PiecesTableProcessedTableManager get pieceId {
    final $_column = $_itemColumn<String>('piece_id')!;

    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pieceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StageTransitionsTableFilterComposer
    extends Composer<_$StudioDatabase, $StageTransitionsTable> {
  $$StageTransitionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PieceStage, PieceStage, String>
  get fromStage => $composableBuilder(
    column: $table.fromStage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<PieceStage, PieceStage, String> get toStage =>
      $composableBuilder(
        column: $table.toStage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  $$PiecesTableFilterComposer get pieceId {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StageTransitionsTableOrderingComposer
    extends Composer<_$StudioDatabase, $StageTransitionsTable> {
  $$StageTransitionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromStage => $composableBuilder(
    column: $table.fromStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toStage => $composableBuilder(
    column: $table.toStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  $$PiecesTableOrderingComposer get pieceId {
    final $$PiecesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableOrderingComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StageTransitionsTableAnnotationComposer
    extends Composer<_$StudioDatabase, $StageTransitionsTable> {
  $$StageTransitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceStage, String> get fromStage =>
      $composableBuilder(column: $table.fromStage, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceStage, String> get toStage =>
      $composableBuilder(column: $table.toStage, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  $$PiecesTableAnnotationComposer get pieceId {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StageTransitionsTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $StageTransitionsTable,
          StageTransitionRow,
          $$StageTransitionsTableFilterComposer,
          $$StageTransitionsTableOrderingComposer,
          $$StageTransitionsTableAnnotationComposer,
          $$StageTransitionsTableCreateCompanionBuilder,
          $$StageTransitionsTableUpdateCompanionBuilder,
          (StageTransitionRow, $$StageTransitionsTableReferences),
          StageTransitionRow,
          PrefetchHooks Function({bool pieceId})
        > {
  $$StageTransitionsTableTableManager(
    _$StudioDatabase db,
    $StageTransitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StageTransitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StageTransitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StageTransitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> pieceId = const Value.absent(),
                Value<PieceStage> fromStage = const Value.absent(),
                Value<PieceStage> toStage = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<String> batchId = const Value.absent(),
              }) => StageTransitionsCompanion(
                sequence: sequence,
                id: id,
                pieceId: pieceId,
                fromStage: fromStage,
                toStage: toStage,
                changedAt: changedAt,
                batchId: batchId,
              ),
          createCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                required String id,
                required String pieceId,
                required PieceStage fromStage,
                required PieceStage toStage,
                required DateTime changedAt,
                required String batchId,
              }) => StageTransitionsCompanion.insert(
                sequence: sequence,
                id: id,
                pieceId: pieceId,
                fromStage: fromStage,
                toStage: toStage,
                changedAt: changedAt,
                batchId: batchId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StageTransitionsTable, StageTransitionRow>(
                    table,
                  ),
                  $$StageTransitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pieceId = false}) {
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
                    if (pieceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pieceId,
                                referencedTable:
                                    $$StageTransitionsTableReferences
                                        ._pieceIdTable(db),
                                referencedColumn:
                                    $$StageTransitionsTableReferences
                                        ._pieceIdTable(db)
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

typedef $$StageTransitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $StageTransitionsTable,
      StageTransitionRow,
      $$StageTransitionsTableFilterComposer,
      $$StageTransitionsTableOrderingComposer,
      $$StageTransitionsTableAnnotationComposer,
      $$StageTransitionsTableCreateCompanionBuilder,
      $$StageTransitionsTableUpdateCompanionBuilder,
      (StageTransitionRow, $$StageTransitionsTableReferences),
      StageTransitionRow,
      PrefetchHooks Function({bool pieceId})
    >;
typedef $$OrdersTableCreateCompanionBuilder =
    OrdersCompanion Function({
      required String id,
      required DateTime createdAt,
      required OrderState state,
      Value<String?> customerName,
      Value<CalendarDay?> promisedDay,
      Value<String?> shippingText,
      Value<bool> shippingConfirmed,
      Value<int> rowid,
    });
typedef $$OrdersTableUpdateCompanionBuilder =
    OrdersCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<OrderState> state,
      Value<String?> customerName,
      Value<CalendarDay?> promisedDay,
      Value<String?> shippingText,
      Value<bool> shippingConfirmed,
      Value<int> rowid,
    });

final class $$OrdersTableReferences
    extends BaseReferences<_$StudioDatabase, $OrdersTable, OrderRow> {
  $$OrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrderItemsTable, List<OrderItemRow>>
  _orderItemsRefsTable(_$StudioDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItems,
    aliasName: 'orders__id__order_items__order_id',
  );

  $$OrderItemsTableProcessedTableManager get orderItemsRefs {
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<PhotoRow>> _photosRefsTable(
    _$StudioDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'orders__id__photos__order_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RemindersTable, List<ReminderRow>>
  _remindersRefsTable(_$StudioDatabase db) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'orders__id__reminders__order_id',
  );

  $$RemindersTableProcessedTableManager get remindersRefs {
    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrdersTableFilterComposer
    extends Composer<_$StudioDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OrderState, OrderState, String> get state =>
      $composableBuilder(
        column: $table.state,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CalendarDay?, CalendarDay, String>
  get promisedDay => $composableBuilder(
    column: $table.promisedDay,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get shippingText => $composableBuilder(
    column: $table.shippingText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shippingConfirmed => $composableBuilder(
    column: $table.shippingConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> orderItemsRefs(
    Expression<bool> Function($$OrderItemsTableFilterComposer f) f,
  ) {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($$RemindersTableFilterComposer f) f,
  ) {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableOrderingComposer
    extends Composer<_$StudioDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promisedDay => $composableBuilder(
    column: $table.promisedDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shippingText => $composableBuilder(
    column: $table.shippingText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shippingConfirmed => $composableBuilder(
    column: $table.shippingConfirmed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$StudioDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OrderState, String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CalendarDay?, String> get promisedDay =>
      $composableBuilder(
        column: $table.promisedDay,
        builder: (column) => column,
      );

  GeneratedColumn<String> get shippingText => $composableBuilder(
    column: $table.shippingText,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shippingConfirmed => $composableBuilder(
    column: $table.shippingConfirmed,
    builder: (column) => column,
  );

  Expression<T> orderItemsRefs<T extends Object>(
    Expression<T> Function($$OrderItemsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($$RemindersTableAnnotationComposer a) f,
  ) {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $OrdersTable,
          OrderRow,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (OrderRow, $$OrdersTableReferences),
          OrderRow,
          PrefetchHooks Function({
            bool orderItemsRefs,
            bool photosRefs,
            bool remindersRefs,
          })
        > {
  $$OrdersTableTableManager(_$StudioDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<OrderState> state = const Value.absent(),
                Value<String?> customerName = const Value.absent(),
                Value<CalendarDay?> promisedDay = const Value.absent(),
                Value<String?> shippingText = const Value.absent(),
                Value<bool> shippingConfirmed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                createdAt: createdAt,
                state: state,
                customerName: customerName,
                promisedDay: promisedDay,
                shippingText: shippingText,
                shippingConfirmed: shippingConfirmed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required OrderState state,
                Value<String?> customerName = const Value.absent(),
                Value<CalendarDay?> promisedDay = const Value.absent(),
                Value<String?> shippingText = const Value.absent(),
                Value<bool> shippingConfirmed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion.insert(
                id: id,
                createdAt: createdAt,
                state: state,
                customerName: customerName,
                promisedDay: promisedDay,
                shippingText: shippingText,
                shippingConfirmed: shippingConfirmed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdersTable, OrderRow>(table),
                  $$OrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                orderItemsRefs = false,
                photosRefs = false,
                remindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (orderItemsRefs) db.orderItems,
                    if (photosRefs) db.photos,
                    if (remindersRefs) db.reminders,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (orderItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderRow,
                          $OrdersTable,
                          OrderItemRow,
                          $OrderItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdersTableReferences
                              ._orderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderRow,
                          $OrdersTable,
                          PhotoRow,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdersTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdersTableReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderRow,
                          $OrdersTable,
                          ReminderRow,
                          $RemindersTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdersTableReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $OrdersTable,
      OrderRow,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (OrderRow, $$OrdersTableReferences),
      OrderRow,
      PrefetchHooks Function({
        bool orderItemsRefs,
        bool photosRefs,
        bool remindersRefs,
      })
    >;
typedef $$OrderItemsTableCreateCompanionBuilder =
    OrderItemsCompanion Function({
      required String id,
      required String orderId,
      Value<String?> pieceId,
      Value<String?> wish,
      Value<int> rowid,
    });
typedef $$OrderItemsTableUpdateCompanionBuilder =
    OrderItemsCompanion Function({
      Value<String> id,
      Value<String> orderId,
      Value<String?> pieceId,
      Value<String?> wish,
      Value<int> rowid,
    });

final class $$OrderItemsTableReferences
    extends BaseReferences<_$StudioDatabase, $OrderItemsTable, OrderItemRow> {
  $$OrderItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$StudioDatabase db) =>
      db.orders.createAlias('order_items__order_id__orders__id');

  $$OrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PiecesTable _pieceIdTable(_$StudioDatabase db) =>
      db.pieces.createAlias('order_items__piece_id__pieces__id');

  $$PiecesTableProcessedTableManager? get pieceId {
    final $_column = $_itemColumn<String>('piece_id');
    if ($_column == null) return null;
    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pieceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OrderItemsTableFilterComposer
    extends Composer<_$StudioDatabase, $OrderItemsTable> {
  $$OrderItemsTableFilterComposer({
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

  ColumnFilters<String> get wish => $composableBuilder(
    column: $table.wish,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableFilterComposer get pieceId {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemsTableOrderingComposer
    extends Composer<_$StudioDatabase, $OrderItemsTable> {
  $$OrderItemsTableOrderingComposer({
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

  ColumnOrderings<String> get wish => $composableBuilder(
    column: $table.wish,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableOrderingComposer get pieceId {
    final $$PiecesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableOrderingComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemsTableAnnotationComposer
    extends Composer<_$StudioDatabase, $OrderItemsTable> {
  $$OrderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get wish =>
      $composableBuilder(column: $table.wish, builder: (column) => column);

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableAnnotationComposer get pieceId {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemsTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $OrderItemsTable,
          OrderItemRow,
          $$OrderItemsTableFilterComposer,
          $$OrderItemsTableOrderingComposer,
          $$OrderItemsTableAnnotationComposer,
          $$OrderItemsTableCreateCompanionBuilder,
          $$OrderItemsTableUpdateCompanionBuilder,
          (OrderItemRow, $$OrderItemsTableReferences),
          OrderItemRow,
          PrefetchHooks Function({bool orderId, bool pieceId})
        > {
  $$OrderItemsTableTableManager(_$StudioDatabase db, $OrderItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String?> pieceId = const Value.absent(),
                Value<String?> wish = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemsCompanion(
                id: id,
                orderId: orderId,
                pieceId: pieceId,
                wish: wish,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orderId,
                Value<String?> pieceId = const Value.absent(),
                Value<String?> wish = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemsCompanion.insert(
                id: id,
                orderId: orderId,
                pieceId: pieceId,
                wish: wish,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderItemsTable, OrderItemRow>(table),
                  $$OrderItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderId = false, pieceId = false}) {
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
                    if (orderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderId,
                                referencedTable: $$OrderItemsTableReferences
                                    ._orderIdTable(db),
                                referencedColumn: $$OrderItemsTableReferences
                                    ._orderIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (pieceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pieceId,
                                referencedTable: $$OrderItemsTableReferences
                                    ._pieceIdTable(db),
                                referencedColumn: $$OrderItemsTableReferences
                                    ._pieceIdTable(db)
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

typedef $$OrderItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $OrderItemsTable,
      OrderItemRow,
      $$OrderItemsTableFilterComposer,
      $$OrderItemsTableOrderingComposer,
      $$OrderItemsTableAnnotationComposer,
      $$OrderItemsTableCreateCompanionBuilder,
      $$OrderItemsTableUpdateCompanionBuilder,
      (OrderItemRow, $$OrderItemsTableReferences),
      OrderItemRow,
      PrefetchHooks Function({bool orderId, bool pieceId})
    >;
typedef $$PhotosTableCreateCompanionBuilder =
    PhotosCompanion Function({
      required String id,
      required String fileName,
      required DateTime createdAt,
      Value<String?> pieceId,
      Value<String?> orderId,
      Value<PieceStage?> stage,
      Value<int> rowid,
    });
typedef $$PhotosTableUpdateCompanionBuilder =
    PhotosCompanion Function({
      Value<String> id,
      Value<String> fileName,
      Value<DateTime> createdAt,
      Value<String?> pieceId,
      Value<String?> orderId,
      Value<PieceStage?> stage,
      Value<int> rowid,
    });

final class $$PhotosTableReferences
    extends BaseReferences<_$StudioDatabase, $PhotosTable, PhotoRow> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PiecesTable _pieceIdTable(_$StudioDatabase db) =>
      db.pieces.createAlias('photos__piece_id__pieces__id');

  $$PiecesTableProcessedTableManager? get pieceId {
    final $_column = $_itemColumn<String>('piece_id');
    if ($_column == null) return null;
    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pieceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrdersTable _orderIdTable(_$StudioDatabase db) =>
      db.orders.createAlias('photos__order_id__orders__id');

  $$OrdersTableProcessedTableManager? get orderId {
    final $_column = $_itemColumn<String>('order_id');
    if ($_column == null) return null;
    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$IdeasTable, List<IdeaRow>> _ideasRefsTable(
    _$StudioDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ideas,
    aliasName: 'photos__id__ideas__photo_id',
  );

  $$IdeasTableProcessedTableManager get ideasRefs {
    final manager = $$IdeasTableTableManager(
      $_db,
      $_db.ideas,
    ).filter((f) => f.photoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ideasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$StudioDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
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

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PieceStage?, PieceStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$PiecesTableFilterComposer get pieceId {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ideasRefs(
    Expression<bool> Function($$IdeasTableFilterComposer f) f,
  ) {
    final $$IdeasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ideas,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IdeasTableFilterComposer(
            $db: $db,
            $table: $db.ideas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$StudioDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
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

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  $$PiecesTableOrderingComposer get pieceId {
    final $$PiecesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableOrderingComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$StudioDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceStage?, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  $$PiecesTableAnnotationComposer get pieceId {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ideasRefs<T extends Object>(
    Expression<T> Function($$IdeasTableAnnotationComposer a) f,
  ) {
    final $$IdeasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ideas,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IdeasTableAnnotationComposer(
            $db: $db,
            $table: $db.ideas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $PhotosTable,
          PhotoRow,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (PhotoRow, $$PhotosTableReferences),
          PhotoRow,
          PrefetchHooks Function({bool pieceId, bool orderId, bool ideasRefs})
        > {
  $$PhotosTableTableManager(_$StudioDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> pieceId = const Value.absent(),
                Value<String?> orderId = const Value.absent(),
                Value<PieceStage?> stage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                fileName: fileName,
                createdAt: createdAt,
                pieceId: pieceId,
                orderId: orderId,
                stage: stage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String fileName,
                required DateTime createdAt,
                Value<String?> pieceId = const Value.absent(),
                Value<String?> orderId = const Value.absent(),
                Value<PieceStage?> stage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                fileName: fileName,
                createdAt: createdAt,
                pieceId: pieceId,
                orderId: orderId,
                stage: stage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, PhotoRow>(table),
                  $$PhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({pieceId = false, orderId = false, ideasRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (ideasRefs) db.ideas],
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
                        if (pieceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.pieceId,
                                    referencedTable: $$PhotosTableReferences
                                        ._pieceIdTable(db),
                                    referencedColumn: $$PhotosTableReferences
                                        ._pieceIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (orderId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.orderId,
                                    referencedTable: $$PhotosTableReferences
                                        ._orderIdTable(db),
                                    referencedColumn: $$PhotosTableReferences
                                        ._orderIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ideasRefs)
                        await $_getPrefetchedDataByColumns<
                          PhotoRow,
                          $PhotosTable,
                          IdeaRow,
                          $IdeasTable
                        >(
                          currentTable: table,
                          referencedTable: $$PhotosTableReferences
                              ._ideasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PhotosTableReferences(db, table, p0).ideasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'photo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $PhotosTable,
      PhotoRow,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (PhotoRow, $$PhotosTableReferences),
      PhotoRow,
      PrefetchHooks Function({bool pieceId, bool orderId, bool ideasRefs})
    >;
typedef $$IdeasTableCreateCompanionBuilder =
    IdeasCompanion Function({
      required String id,
      required DateTime createdAt,
      Value<String?> content,
      Value<String?> audioFileName,
      Value<String?> photoId,
      Value<String?> promotedPieceId,
      Value<int> rowid,
    });
typedef $$IdeasTableUpdateCompanionBuilder =
    IdeasCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<String?> content,
      Value<String?> audioFileName,
      Value<String?> photoId,
      Value<String?> promotedPieceId,
      Value<int> rowid,
    });

final class $$IdeasTableReferences
    extends BaseReferences<_$StudioDatabase, $IdeasTable, IdeaRow> {
  $$IdeasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PhotosTable _photoIdTable(_$StudioDatabase db) =>
      db.photos.createAlias('ideas__photo_id__photos__id');

  $$PhotosTableProcessedTableManager? get photoId {
    final $_column = $_itemColumn<String>('photo_id');
    if ($_column == null) return null;
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_photoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PiecesTable _promotedPieceIdTable(_$StudioDatabase db) =>
      db.pieces.createAlias('ideas__promoted_piece_id__pieces__id');

  $$PiecesTableProcessedTableManager? get promotedPieceId {
    final $_column = $_itemColumn<String>('promoted_piece_id');
    if ($_column == null) return null;
    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_promotedPieceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IdeasTableFilterComposer
    extends Composer<_$StudioDatabase, $IdeasTable> {
  $$IdeasTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioFileName => $composableBuilder(
    column: $table.audioFileName,
    builder: (column) => ColumnFilters(column),
  );

  $$PhotosTableFilterComposer get photoId {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableFilterComposer get promotedPieceId {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.promotedPieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IdeasTableOrderingComposer
    extends Composer<_$StudioDatabase, $IdeasTable> {
  $$IdeasTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioFileName => $composableBuilder(
    column: $table.audioFileName,
    builder: (column) => ColumnOrderings(column),
  );

  $$PhotosTableOrderingComposer get photoId {
    final $$PhotosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableOrderingComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableOrderingComposer get promotedPieceId {
    final $$PiecesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.promotedPieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableOrderingComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IdeasTableAnnotationComposer
    extends Composer<_$StudioDatabase, $IdeasTable> {
  $$IdeasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get audioFileName => $composableBuilder(
    column: $table.audioFileName,
    builder: (column) => column,
  );

  $$PhotosTableAnnotationComposer get photoId {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableAnnotationComposer get promotedPieceId {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.promotedPieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IdeasTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $IdeasTable,
          IdeaRow,
          $$IdeasTableFilterComposer,
          $$IdeasTableOrderingComposer,
          $$IdeasTableAnnotationComposer,
          $$IdeasTableCreateCompanionBuilder,
          $$IdeasTableUpdateCompanionBuilder,
          (IdeaRow, $$IdeasTableReferences),
          IdeaRow,
          PrefetchHooks Function({bool photoId, bool promotedPieceId})
        > {
  $$IdeasTableTableManager(_$StudioDatabase db, $IdeasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IdeasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IdeasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IdeasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> audioFileName = const Value.absent(),
                Value<String?> photoId = const Value.absent(),
                Value<String?> promotedPieceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IdeasCompanion(
                id: id,
                createdAt: createdAt,
                content: content,
                audioFileName: audioFileName,
                photoId: photoId,
                promotedPieceId: promotedPieceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                Value<String?> content = const Value.absent(),
                Value<String?> audioFileName = const Value.absent(),
                Value<String?> photoId = const Value.absent(),
                Value<String?> promotedPieceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IdeasCompanion.insert(
                id: id,
                createdAt: createdAt,
                content: content,
                audioFileName: audioFileName,
                photoId: photoId,
                promotedPieceId: promotedPieceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IdeasTable, IdeaRow>(table),
                  $$IdeasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({photoId = false, promotedPieceId = false}) {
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
                    if (photoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.photoId,
                                referencedTable: $$IdeasTableReferences
                                    ._photoIdTable(db),
                                referencedColumn: $$IdeasTableReferences
                                    ._photoIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (promotedPieceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.promotedPieceId,
                                referencedTable: $$IdeasTableReferences
                                    ._promotedPieceIdTable(db),
                                referencedColumn: $$IdeasTableReferences
                                    ._promotedPieceIdTable(db)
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

typedef $$IdeasTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $IdeasTable,
      IdeaRow,
      $$IdeasTableFilterComposer,
      $$IdeasTableOrderingComposer,
      $$IdeasTableAnnotationComposer,
      $$IdeasTableCreateCompanionBuilder,
      $$IdeasTableUpdateCompanionBuilder,
      (IdeaRow, $$IdeasTableReferences),
      IdeaRow,
      PrefetchHooks Function({bool photoId, bool promotedPieceId})
    >;
typedef $$RemindersTableCreateCompanionBuilder =
    RemindersCompanion Function({
      required String id,
      Value<String?> orderId,
      Value<String?> pieceId,
      Value<PieceStage?> stage,
      required CalendarDay day,
      required ReminderWindow window,
      required ReminderState state,
      Value<int> rowid,
    });
typedef $$RemindersTableUpdateCompanionBuilder =
    RemindersCompanion Function({
      Value<String> id,
      Value<String?> orderId,
      Value<String?> pieceId,
      Value<PieceStage?> stage,
      Value<CalendarDay> day,
      Value<ReminderWindow> window,
      Value<ReminderState> state,
      Value<int> rowid,
    });

final class $$RemindersTableReferences
    extends BaseReferences<_$StudioDatabase, $RemindersTable, ReminderRow> {
  $$RemindersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$StudioDatabase db) =>
      db.orders.createAlias('reminders__order_id__orders__id');

  $$OrdersTableProcessedTableManager? get orderId {
    final $_column = $_itemColumn<String>('order_id');
    if ($_column == null) return null;
    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PiecesTable _pieceIdTable(_$StudioDatabase db) =>
      db.pieces.createAlias('reminders__piece_id__pieces__id');

  $$PiecesTableProcessedTableManager? get pieceId {
    final $_column = $_itemColumn<String>('piece_id');
    if ($_column == null) return null;
    final manager = $$PiecesTableTableManager(
      $_db,
      $_db.pieces,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pieceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RemindersTableFilterComposer
    extends Composer<_$StudioDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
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

  ColumnWithTypeConverterFilters<PieceStage?, PieceStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<CalendarDay, CalendarDay, String> get day =>
      $composableBuilder(
        column: $table.day,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ReminderWindow, ReminderWindow, String>
  get window => $composableBuilder(
    column: $table.window,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ReminderState, ReminderState, String>
  get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableFilterComposer get pieceId {
    final $$PiecesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableFilterComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableOrderingComposer
    extends Composer<_$StudioDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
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

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get window => $composableBuilder(
    column: $table.window,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableOrderingComposer get pieceId {
    final $$PiecesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableOrderingComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$StudioDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PieceStage?, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CalendarDay, String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReminderWindow, String> get window =>
      $composableBuilder(column: $table.window, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReminderState, String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PiecesTableAnnotationComposer get pieceId {
    final $$PiecesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pieceId,
      referencedTable: $db.pieces,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PiecesTableAnnotationComposer(
            $db: $db,
            $table: $db.pieces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$StudioDatabase,
          $RemindersTable,
          ReminderRow,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (ReminderRow, $$RemindersTableReferences),
          ReminderRow,
          PrefetchHooks Function({bool orderId, bool pieceId})
        > {
  $$RemindersTableTableManager(_$StudioDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> orderId = const Value.absent(),
                Value<String?> pieceId = const Value.absent(),
                Value<PieceStage?> stage = const Value.absent(),
                Value<CalendarDay> day = const Value.absent(),
                Value<ReminderWindow> window = const Value.absent(),
                Value<ReminderState> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                orderId: orderId,
                pieceId: pieceId,
                stage: stage,
                day: day,
                window: window,
                state: state,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> orderId = const Value.absent(),
                Value<String?> pieceId = const Value.absent(),
                Value<PieceStage?> stage = const Value.absent(),
                required CalendarDay day,
                required ReminderWindow window,
                required ReminderState state,
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                orderId: orderId,
                pieceId: pieceId,
                stage: stage,
                day: day,
                window: window,
                state: state,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemindersTable, ReminderRow>(table),
                  $$RemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderId = false, pieceId = false}) {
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
                    if (orderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderId,
                                referencedTable: $$RemindersTableReferences
                                    ._orderIdTable(db),
                                referencedColumn: $$RemindersTableReferences
                                    ._orderIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (pieceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pieceId,
                                referencedTable: $$RemindersTableReferences
                                    ._pieceIdTable(db),
                                referencedColumn: $$RemindersTableReferences
                                    ._pieceIdTable(db)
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

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$StudioDatabase,
      $RemindersTable,
      ReminderRow,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (ReminderRow, $$RemindersTableReferences),
      ReminderRow,
      PrefetchHooks Function({bool orderId, bool pieceId})
    >;

class $StudioDatabaseManager {
  final _$StudioDatabase _db;
  $StudioDatabaseManager(this._db);
  $$DesignsTableTableManager get designs =>
      $$DesignsTableTableManager(_db, _db.designs);
  $$PiecesTableTableManager get pieces =>
      $$PiecesTableTableManager(_db, _db.pieces);
  $$StageTransitionsTableTableManager get stageTransitions =>
      $$StageTransitionsTableTableManager(_db, _db.stageTransitions);
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
  $$OrderItemsTableTableManager get orderItems =>
      $$OrderItemsTableTableManager(_db, _db.orderItems);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$IdeasTableTableManager get ideas =>
      $$IdeasTableTableManager(_db, _db.ideas);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
}

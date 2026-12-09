// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: type=lint
class MealTableData extends DataClass implements Insertable<MealTableData> {
  final String idMeal;
  final String strMeal;
  final String strCategory;
  final String strArea;
  final String strMealThumb;
  MealTableData(
      {required this.idMeal,
      required this.strMeal,
      required this.strCategory,
      required this.strArea,
      required this.strMealThumb});
  factory MealTableData.fromData(Map<String, dynamic> data, {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return MealTableData(
      idMeal: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}idMeal'])!,
      strMeal: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strMeal'])!,
      strCategory: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strCategory'])!,
      strArea: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strArea'])!,
      strMealThumb: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strMealThumb'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['idMeal'] = Variable<String>(idMeal);
    map['strMeal'] = Variable<String>(strMeal);
    map['strCategory'] = Variable<String>(strCategory);
    map['strArea'] = Variable<String>(strArea);
    map['strMealThumb'] = Variable<String>(strMealThumb);
    return map;
  }

  MealTableCompanion toCompanion(bool nullToAbsent) {
    return MealTableCompanion(
      idMeal: Value(idMeal),
      strMeal: Value(strMeal),
      strCategory: Value(strCategory),
      strArea: Value(strArea),
      strMealThumb: Value(strMealThumb),
    );
  }

  factory MealTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealTableData(
      idMeal: serializer.fromJson<String>(json['idMeal']),
      strMeal: serializer.fromJson<String>(json['strMeal']),
      strCategory: serializer.fromJson<String>(json['strCategory']),
      strArea: serializer.fromJson<String>(json['strArea']),
      strMealThumb: serializer.fromJson<String>(json['strMealThumb']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idMeal': serializer.toJson<String>(idMeal),
      'strMeal': serializer.toJson<String>(strMeal),
      'strCategory': serializer.toJson<String>(strCategory),
      'strArea': serializer.toJson<String>(strArea),
      'strMealThumb': serializer.toJson<String>(strMealThumb),
    };
  }

  MealTableData copyWith(
          {String? idMeal,
          String? strMeal,
          String? strCategory,
          String? strArea,
          String? strMealThumb}) =>
      MealTableData(
        idMeal: idMeal ?? this.idMeal,
        strMeal: strMeal ?? this.strMeal,
        strCategory: strCategory ?? this.strCategory,
        strArea: strArea ?? this.strArea,
        strMealThumb: strMealThumb ?? this.strMealThumb,
      );
  @override
  String toString() {
    return (StringBuffer('MealTableData(')
          ..write('idMeal: $idMeal, ')
          ..write('strMeal: $strMeal, ')
          ..write('strCategory: $strCategory, ')
          ..write('strArea: $strArea, ')
          ..write('strMealThumb: $strMealThumb')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(idMeal, strMeal, strCategory, strArea, strMealThumb);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealTableData &&
          other.idMeal == this.idMeal &&
          other.strMeal == this.strMeal &&
          other.strCategory == this.strCategory &&
          other.strArea == this.strArea &&
          other.strMealThumb == this.strMealThumb);
}

class MealTableCompanion extends UpdateCompanion<MealTableData> {
  final Value<String> idMeal;
  final Value<String> strMeal;
  final Value<String> strCategory;
  final Value<String> strArea;
  final Value<String> strMealThumb;
  const MealTableCompanion({
    this.idMeal = const Value.absent(),
    this.strMeal = const Value.absent(),
    this.strCategory = const Value.absent(),
    this.strArea = const Value.absent(),
    this.strMealThumb = const Value.absent(),
  });
  MealTableCompanion.insert({
    required String idMeal,
    required String strMeal,
    required String strCategory,
    required String strArea,
    required String strMealThumb,
  })  : idMeal = Value(idMeal),
        strMeal = Value(strMeal),
        strCategory = Value(strCategory),
        strArea = Value(strArea),
        strMealThumb = Value(strMealThumb);
  static Insertable<MealTableData> custom({
    Expression<String>? idMeal,
    Expression<String>? strMeal,
    Expression<String>? strCategory,
    Expression<String>? strArea,
    Expression<String>? strMealThumb,
  }) {
    return RawValuesInsertable({
      if (idMeal != null) 'idMeal': idMeal,
      if (strMeal != null) 'strMeal': strMeal,
      if (strCategory != null) 'strCategory': strCategory,
      if (strArea != null) 'strArea': strArea,
      if (strMealThumb != null) 'strMealThumb': strMealThumb,
    });
  }

  MealTableCompanion copyWith(
      {Value<String>? idMeal,
      Value<String>? strMeal,
      Value<String>? strCategory,
      Value<String>? strArea,
      Value<String>? strMealThumb}) {
    return MealTableCompanion(
      idMeal: idMeal ?? this.idMeal,
      strMeal: strMeal ?? this.strMeal,
      strCategory: strCategory ?? this.strCategory,
      strArea: strArea ?? this.strArea,
      strMealThumb: strMealThumb ?? this.strMealThumb,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idMeal.present) {
      map['idMeal'] = Variable<String>(idMeal.value);
    }
    if (strMeal.present) {
      map['strMeal'] = Variable<String>(strMeal.value);
    }
    if (strCategory.present) {
      map['strCategory'] = Variable<String>(strCategory.value);
    }
    if (strArea.present) {
      map['strArea'] = Variable<String>(strArea.value);
    }
    if (strMealThumb.present) {
      map['strMealThumb'] = Variable<String>(strMealThumb.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealTableCompanion(')
          ..write('idMeal: $idMeal, ')
          ..write('strMeal: $strMeal, ')
          ..write('strCategory: $strCategory, ')
          ..write('strArea: $strArea, ')
          ..write('strMealThumb: $strMealThumb')
          ..write(')'))
        .toString();
  }
}

class $MealTableTable extends MealTable
    with TableInfo<$MealTableTable, MealTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealTableTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMealMeta = const VerificationMeta('idMeal');
  @override
  late final GeneratedColumn<String?> idMeal = GeneratedColumn<String?>(
      'idMeal', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strMealMeta = const VerificationMeta('strMeal');
  @override
  late final GeneratedColumn<String?> strMeal = GeneratedColumn<String?>(
      'strMeal', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strCategoryMeta =
      const VerificationMeta('strCategory');
  @override
  late final GeneratedColumn<String?> strCategory = GeneratedColumn<String?>(
      'strCategory', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strAreaMeta = const VerificationMeta('strArea');
  @override
  late final GeneratedColumn<String?> strArea = GeneratedColumn<String?>(
      'strArea', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strMealThumbMeta =
      const VerificationMeta('strMealThumb');
  @override
  late final GeneratedColumn<String?> strMealThumb = GeneratedColumn<String?>(
      'strMealThumb', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [idMeal, strMeal, strCategory, strArea, strMealThumb];
  @override
  String get aliasedName => _alias ?? 'meal_table';
  @override
  String get actualTableName => 'meal_table';
  @override
  VerificationContext validateIntegrity(Insertable<MealTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('idMeal')) {
      context.handle(_idMealMeta,
          idMeal.isAcceptableOrUnknown(data['idMeal']!, _idMealMeta));
    } else if (isInserting) {
      context.missing(_idMealMeta);
    }
    if (data.containsKey('strMeal')) {
      context.handle(_strMealMeta,
          strMeal.isAcceptableOrUnknown(data['strMeal']!, _strMealMeta));
    } else if (isInserting) {
      context.missing(_strMealMeta);
    }
    if (data.containsKey('strCategory')) {
      context.handle(
          _strCategoryMeta,
          strCategory.isAcceptableOrUnknown(
              data['strCategory']!, _strCategoryMeta));
    } else if (isInserting) {
      context.missing(_strCategoryMeta);
    }
    if (data.containsKey('strArea')) {
      context.handle(_strAreaMeta,
          strArea.isAcceptableOrUnknown(data['strArea']!, _strAreaMeta));
    } else if (isInserting) {
      context.missing(_strAreaMeta);
    }
    if (data.containsKey('strMealThumb')) {
      context.handle(
          _strMealThumbMeta,
          strMealThumb.isAcceptableOrUnknown(
              data['strMealThumb']!, _strMealThumbMeta));
    } else if (isInserting) {
      context.missing(_strMealThumbMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  MealTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    return MealTableData.fromData(data,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $MealTableTable createAlias(String alias) {
    return $MealTableTable(attachedDatabase, alias);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $MealTableTable mealTable = $MealTableTable(this);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [mealTable];
}

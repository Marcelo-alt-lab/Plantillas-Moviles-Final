// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: type=lint
class CockteleoData extends DataClass implements Insertable<CockteleoData> {
  final int idDrink;
  final String strDrink;
  final String strCategory;
  final String strAlcoholic;
  final String strDrinkThumb;
  final String strInstructionsES;
  final String dateModified;
  CockteleoData(
      {required this.idDrink,
      required this.strDrink,
      required this.strCategory,
      required this.strAlcoholic,
      required this.strDrinkThumb,
      required this.strInstructionsES,
      required this.dateModified});
  factory CockteleoData.fromData(Map<String, dynamic> data, {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return CockteleoData(
      idDrink: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}idDrink'])!,
      strDrink: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strDrink'])!,
      strCategory: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strCategory'])!,
      strAlcoholic: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strAlcoholic'])!,
      strDrinkThumb: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}strDrinkThumb'])!,
      strInstructionsES: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}strInstructionsES'])!,
      dateModified: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}dateModified'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['idDrink'] = Variable<int>(idDrink);
    map['strDrink'] = Variable<String>(strDrink);
    map['strCategory'] = Variable<String>(strCategory);
    map['strAlcoholic'] = Variable<String>(strAlcoholic);
    map['strDrinkThumb'] = Variable<String>(strDrinkThumb);
    map['strInstructionsES'] = Variable<String>(strInstructionsES);
    map['dateModified'] = Variable<String>(dateModified);
    return map;
  }

  CockteleoCompanion toCompanion(bool nullToAbsent) {
    return CockteleoCompanion(
      idDrink: Value(idDrink),
      strDrink: Value(strDrink),
      strCategory: Value(strCategory),
      strAlcoholic: Value(strAlcoholic),
      strDrinkThumb: Value(strDrinkThumb),
      strInstructionsES: Value(strInstructionsES),
      dateModified: Value(dateModified),
    );
  }

  factory CockteleoData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CockteleoData(
      idDrink: serializer.fromJson<int>(json['idDrink']),
      strDrink: serializer.fromJson<String>(json['strDrink']),
      strCategory: serializer.fromJson<String>(json['strCategory']),
      strAlcoholic: serializer.fromJson<String>(json['strAlcoholic']),
      strDrinkThumb: serializer.fromJson<String>(json['strDrinkThumb']),
      strInstructionsES: serializer.fromJson<String>(json['strInstructionsES']),
      dateModified: serializer.fromJson<String>(json['dateModified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idDrink': serializer.toJson<int>(idDrink),
      'strDrink': serializer.toJson<String>(strDrink),
      'strCategory': serializer.toJson<String>(strCategory),
      'strAlcoholic': serializer.toJson<String>(strAlcoholic),
      'strDrinkThumb': serializer.toJson<String>(strDrinkThumb),
      'strInstructionsES': serializer.toJson<String>(strInstructionsES),
      'dateModified': serializer.toJson<String>(dateModified),
    };
  }

  CockteleoData copyWith(
          {int? idDrink,
          String? strDrink,
          String? strCategory,
          String? strAlcoholic,
          String? strDrinkThumb,
          String? strInstructionsES,
          String? dateModified}) =>
      CockteleoData(
        idDrink: idDrink ?? this.idDrink,
        strDrink: strDrink ?? this.strDrink,
        strCategory: strCategory ?? this.strCategory,
        strAlcoholic: strAlcoholic ?? this.strAlcoholic,
        strDrinkThumb: strDrinkThumb ?? this.strDrinkThumb,
        strInstructionsES: strInstructionsES ?? this.strInstructionsES,
        dateModified: dateModified ?? this.dateModified,
      );
  @override
  String toString() {
    return (StringBuffer('CockteleoData(')
          ..write('idDrink: $idDrink, ')
          ..write('strDrink: $strDrink, ')
          ..write('strCategory: $strCategory, ')
          ..write('strAlcoholic: $strAlcoholic, ')
          ..write('strDrinkThumb: $strDrinkThumb, ')
          ..write('strInstructionsES: $strInstructionsES, ')
          ..write('dateModified: $dateModified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(idDrink, strDrink, strCategory, strAlcoholic,
      strDrinkThumb, strInstructionsES, dateModified);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CockteleoData &&
          other.idDrink == this.idDrink &&
          other.strDrink == this.strDrink &&
          other.strCategory == this.strCategory &&
          other.strAlcoholic == this.strAlcoholic &&
          other.strDrinkThumb == this.strDrinkThumb &&
          other.strInstructionsES == this.strInstructionsES &&
          other.dateModified == this.dateModified);
}

class CockteleoCompanion extends UpdateCompanion<CockteleoData> {
  final Value<int> idDrink;
  final Value<String> strDrink;
  final Value<String> strCategory;
  final Value<String> strAlcoholic;
  final Value<String> strDrinkThumb;
  final Value<String> strInstructionsES;
  final Value<String> dateModified;
  const CockteleoCompanion({
    this.idDrink = const Value.absent(),
    this.strDrink = const Value.absent(),
    this.strCategory = const Value.absent(),
    this.strAlcoholic = const Value.absent(),
    this.strDrinkThumb = const Value.absent(),
    this.strInstructionsES = const Value.absent(),
    this.dateModified = const Value.absent(),
  });
  CockteleoCompanion.insert({
    required int idDrink,
    required String strDrink,
    required String strCategory,
    required String strAlcoholic,
    required String strDrinkThumb,
    required String strInstructionsES,
    required String dateModified,
  })  : idDrink = Value(idDrink),
        strDrink = Value(strDrink),
        strCategory = Value(strCategory),
        strAlcoholic = Value(strAlcoholic),
        strDrinkThumb = Value(strDrinkThumb),
        strInstructionsES = Value(strInstructionsES),
        dateModified = Value(dateModified);
  static Insertable<CockteleoData> custom({
    Expression<int>? idDrink,
    Expression<String>? strDrink,
    Expression<String>? strCategory,
    Expression<String>? strAlcoholic,
    Expression<String>? strDrinkThumb,
    Expression<String>? strInstructionsES,
    Expression<String>? dateModified,
  }) {
    return RawValuesInsertable({
      if (idDrink != null) 'idDrink': idDrink,
      if (strDrink != null) 'strDrink': strDrink,
      if (strCategory != null) 'strCategory': strCategory,
      if (strAlcoholic != null) 'strAlcoholic': strAlcoholic,
      if (strDrinkThumb != null) 'strDrinkThumb': strDrinkThumb,
      if (strInstructionsES != null) 'strInstructionsES': strInstructionsES,
      if (dateModified != null) 'dateModified': dateModified,
    });
  }

  CockteleoCompanion copyWith(
      {Value<int>? idDrink,
      Value<String>? strDrink,
      Value<String>? strCategory,
      Value<String>? strAlcoholic,
      Value<String>? strDrinkThumb,
      Value<String>? strInstructionsES,
      Value<String>? dateModified}) {
    return CockteleoCompanion(
      idDrink: idDrink ?? this.idDrink,
      strDrink: strDrink ?? this.strDrink,
      strCategory: strCategory ?? this.strCategory,
      strAlcoholic: strAlcoholic ?? this.strAlcoholic,
      strDrinkThumb: strDrinkThumb ?? this.strDrinkThumb,
      strInstructionsES: strInstructionsES ?? this.strInstructionsES,
      dateModified: dateModified ?? this.dateModified,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idDrink.present) {
      map['idDrink'] = Variable<int>(idDrink.value);
    }
    if (strDrink.present) {
      map['strDrink'] = Variable<String>(strDrink.value);
    }
    if (strCategory.present) {
      map['strCategory'] = Variable<String>(strCategory.value);
    }
    if (strAlcoholic.present) {
      map['strAlcoholic'] = Variable<String>(strAlcoholic.value);
    }
    if (strDrinkThumb.present) {
      map['strDrinkThumb'] = Variable<String>(strDrinkThumb.value);
    }
    if (strInstructionsES.present) {
      map['strInstructionsES'] = Variable<String>(strInstructionsES.value);
    }
    if (dateModified.present) {
      map['dateModified'] = Variable<String>(dateModified.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CockteleoCompanion(')
          ..write('idDrink: $idDrink, ')
          ..write('strDrink: $strDrink, ')
          ..write('strCategory: $strCategory, ')
          ..write('strAlcoholic: $strAlcoholic, ')
          ..write('strDrinkThumb: $strDrinkThumb, ')
          ..write('strInstructionsES: $strInstructionsES, ')
          ..write('dateModified: $dateModified')
          ..write(')'))
        .toString();
  }
}

class $CockteleoTable extends Cockteleo
    with TableInfo<$CockteleoTable, CockteleoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CockteleoTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idDrinkMeta = const VerificationMeta('idDrink');
  @override
  late final GeneratedColumn<int?> idDrink = GeneratedColumn<int?>(
      'idDrink', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _strDrinkMeta = const VerificationMeta('strDrink');
  @override
  late final GeneratedColumn<String?> strDrink = GeneratedColumn<String?>(
      'strDrink', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strCategoryMeta =
      const VerificationMeta('strCategory');
  @override
  late final GeneratedColumn<String?> strCategory = GeneratedColumn<String?>(
      'strCategory', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strAlcoholicMeta =
      const VerificationMeta('strAlcoholic');
  @override
  late final GeneratedColumn<String?> strAlcoholic = GeneratedColumn<String?>(
      'strAlcoholic', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strDrinkThumbMeta =
      const VerificationMeta('strDrinkThumb');
  @override
  late final GeneratedColumn<String?> strDrinkThumb = GeneratedColumn<String?>(
      'strDrinkThumb', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _strInstructionsESMeta =
      const VerificationMeta('strInstructionsES');
  @override
  late final GeneratedColumn<String?> strInstructionsES =
      GeneratedColumn<String?>('strInstructionsES', aliasedName, false,
          type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _dateModifiedMeta =
      const VerificationMeta('dateModified');
  @override
  late final GeneratedColumn<String?> dateModified = GeneratedColumn<String?>(
      'dateModified', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        idDrink,
        strDrink,
        strCategory,
        strAlcoholic,
        strDrinkThumb,
        strInstructionsES,
        dateModified
      ];
  @override
  String get aliasedName => _alias ?? 'cockteleo';
  @override
  String get actualTableName => 'cockteleo';
  @override
  VerificationContext validateIntegrity(Insertable<CockteleoData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('idDrink')) {
      context.handle(_idDrinkMeta,
          idDrink.isAcceptableOrUnknown(data['idDrink']!, _idDrinkMeta));
    } else if (isInserting) {
      context.missing(_idDrinkMeta);
    }
    if (data.containsKey('strDrink')) {
      context.handle(_strDrinkMeta,
          strDrink.isAcceptableOrUnknown(data['strDrink']!, _strDrinkMeta));
    } else if (isInserting) {
      context.missing(_strDrinkMeta);
    }
    if (data.containsKey('strCategory')) {
      context.handle(
          _strCategoryMeta,
          strCategory.isAcceptableOrUnknown(
              data['strCategory']!, _strCategoryMeta));
    } else if (isInserting) {
      context.missing(_strCategoryMeta);
    }
    if (data.containsKey('strAlcoholic')) {
      context.handle(
          _strAlcoholicMeta,
          strAlcoholic.isAcceptableOrUnknown(
              data['strAlcoholic']!, _strAlcoholicMeta));
    } else if (isInserting) {
      context.missing(_strAlcoholicMeta);
    }
    if (data.containsKey('strDrinkThumb')) {
      context.handle(
          _strDrinkThumbMeta,
          strDrinkThumb.isAcceptableOrUnknown(
              data['strDrinkThumb']!, _strDrinkThumbMeta));
    } else if (isInserting) {
      context.missing(_strDrinkThumbMeta);
    }
    if (data.containsKey('strInstructionsES')) {
      context.handle(
          _strInstructionsESMeta,
          strInstructionsES.isAcceptableOrUnknown(
              data['strInstructionsES']!, _strInstructionsESMeta));
    } else if (isInserting) {
      context.missing(_strInstructionsESMeta);
    }
    if (data.containsKey('dateModified')) {
      context.handle(
          _dateModifiedMeta,
          dateModified.isAcceptableOrUnknown(
              data['dateModified']!, _dateModifiedMeta));
    } else if (isInserting) {
      context.missing(_dateModifiedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  CockteleoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    return CockteleoData.fromData(data,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $CockteleoTable createAlias(String alias) {
    return $CockteleoTable(attachedDatabase, alias);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $CockteleoTable cockteleo = $CockteleoTable(this);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cockteleo];
}

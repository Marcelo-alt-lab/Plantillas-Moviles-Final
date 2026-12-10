// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: type=lint
class RecipeTableData extends DataClass implements Insertable<RecipeTableData> {
  final int id;
  final String name;
  final String cuisine;
  final String difficulty;
  final String image;
  final String ingredients;
  RecipeTableData(
      {required this.id,
      required this.name,
      required this.cuisine,
      required this.difficulty,
      required this.image,
      required this.ingredients});
  factory RecipeTableData.fromData(Map<String, dynamic> data,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return RecipeTableData(
      id: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      name: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}name'])!,
      cuisine: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}cuisine'])!,
      difficulty: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}difficulty'])!,
      image: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}image'])!,
      ingredients: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}ingredients'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['cuisine'] = Variable<String>(cuisine);
    map['difficulty'] = Variable<String>(difficulty);
    map['image'] = Variable<String>(image);
    map['ingredients'] = Variable<String>(ingredients);
    return map;
  }

  RecipeTableCompanion toCompanion(bool nullToAbsent) {
    return RecipeTableCompanion(
      id: Value(id),
      name: Value(name),
      cuisine: Value(cuisine),
      difficulty: Value(difficulty),
      image: Value(image),
      ingredients: Value(ingredients),
    );
  }

  factory RecipeTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      cuisine: serializer.fromJson<String>(json['cuisine']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      image: serializer.fromJson<String>(json['image']),
      ingredients: serializer.fromJson<String>(json['ingredients']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'cuisine': serializer.toJson<String>(cuisine),
      'difficulty': serializer.toJson<String>(difficulty),
      'image': serializer.toJson<String>(image),
      'ingredients': serializer.toJson<String>(ingredients),
    };
  }

  RecipeTableData copyWith(
          {int? id,
          String? name,
          String? cuisine,
          String? difficulty,
          String? image,
          String? ingredients}) =>
      RecipeTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        cuisine: cuisine ?? this.cuisine,
        difficulty: difficulty ?? this.difficulty,
        image: image ?? this.image,
        ingredients: ingredients ?? this.ingredients,
      );
  @override
  String toString() {
    return (StringBuffer('RecipeTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cuisine: $cuisine, ')
          ..write('difficulty: $difficulty, ')
          ..write('image: $image, ')
          ..write('ingredients: $ingredients')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, cuisine, difficulty, image, ingredients);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.cuisine == this.cuisine &&
          other.difficulty == this.difficulty &&
          other.image == this.image &&
          other.ingredients == this.ingredients);
}

class RecipeTableCompanion extends UpdateCompanion<RecipeTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> cuisine;
  final Value<String> difficulty;
  final Value<String> image;
  final Value<String> ingredients;
  const RecipeTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.cuisine = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.image = const Value.absent(),
    this.ingredients = const Value.absent(),
  });
  RecipeTableCompanion.insert({
    required int id,
    required String name,
    required String cuisine,
    required String difficulty,
    required String image,
    required String ingredients,
  })  : id = Value(id),
        name = Value(name),
        cuisine = Value(cuisine),
        difficulty = Value(difficulty),
        image = Value(image),
        ingredients = Value(ingredients);
  static Insertable<RecipeTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? cuisine,
    Expression<String>? difficulty,
    Expression<String>? image,
    Expression<String>? ingredients,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (cuisine != null) 'cuisine': cuisine,
      if (difficulty != null) 'difficulty': difficulty,
      if (image != null) 'image': image,
      if (ingredients != null) 'ingredients': ingredients,
    });
  }

  RecipeTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? cuisine,
      Value<String>? difficulty,
      Value<String>? image,
      Value<String>? ingredients}) {
    return RecipeTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      cuisine: cuisine ?? this.cuisine,
      difficulty: difficulty ?? this.difficulty,
      image: image ?? this.image,
      ingredients: ingredients ?? this.ingredients,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cuisine.present) {
      map['cuisine'] = Variable<String>(cuisine.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (ingredients.present) {
      map['ingredients'] = Variable<String>(ingredients.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cuisine: $cuisine, ')
          ..write('difficulty: $difficulty, ')
          ..write('image: $image, ')
          ..write('ingredients: $ingredients')
          ..write(')'))
        .toString();
  }
}

class $RecipeTableTable extends RecipeTable
    with TableInfo<$RecipeTableTable, RecipeTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeTableTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int?> id = GeneratedColumn<int?>(
      'id', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String?> name = GeneratedColumn<String?>(
      'name', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _cuisineMeta = const VerificationMeta('cuisine');
  @override
  late final GeneratedColumn<String?> cuisine = GeneratedColumn<String?>(
      'cuisine', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _difficultyMeta = const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<String?> difficulty = GeneratedColumn<String?>(
      'difficulty', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String?> image = GeneratedColumn<String?>(
      'image', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _ingredientsMeta =
      const VerificationMeta('ingredients');
  @override
  late final GeneratedColumn<String?> ingredients = GeneratedColumn<String?>(
      'ingredients', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, cuisine, difficulty, image, ingredients];
  @override
  String get aliasedName => _alias ?? 'recipe_table';
  @override
  String get actualTableName => 'recipe_table';
  @override
  VerificationContext validateIntegrity(Insertable<RecipeTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('cuisine')) {
      context.handle(_cuisineMeta,
          cuisine.isAcceptableOrUnknown(data['cuisine']!, _cuisineMeta));
    } else if (isInserting) {
      context.missing(_cuisineMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    if (data.containsKey('ingredients')) {
      context.handle(
          _ingredientsMeta,
          ingredients.isAcceptableOrUnknown(
              data['ingredients']!, _ingredientsMeta));
    } else if (isInserting) {
      context.missing(_ingredientsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  RecipeTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    return RecipeTableData.fromData(data,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $RecipeTableTable createAlias(String alias) {
    return $RecipeTableTable(attachedDatabase, alias);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $RecipeTableTable recipeTable = $RecipeTableTable(this);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [recipeTable];
}

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class RecipeTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text().named('name')();
  TextColumn get cuisine => text().named('cuisine')();
  TextColumn get difficulty => text().named('difficulty')();
  TextColumn get image => text().named('image')();
  TextColumn get ingredients => text().named('ingredients')();

}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbRecipe.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [RecipeTable])
class AppDatabase extends _$AppDatabase {

  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertRecipe(RecipeTableCompanion data) => into(recipeTable).insert(data);
  Future<List<RecipeTableData>> getListRecipes() => select(recipeTable).get();
  Future<int> updateRecipe(int id, RecipeTableCompanion data) =>
      (update(recipeTable)..where((t) => t.id.equals(id))).write(data);
  Future<int> deleteRecipe(int id) =>
      (delete(recipeTable)..where((t) => t.id.equals(id))).go();

}
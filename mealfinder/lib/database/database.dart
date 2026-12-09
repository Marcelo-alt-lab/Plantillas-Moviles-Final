import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class MealTable extends Table {
  TextColumn get idMeal => text().named('idMeal')();
  TextColumn get strMeal => text().named('strMeal')();
  TextColumn get strCategory => text().named('strCategory')();
  TextColumn get strArea => text().named('strArea')();
  TextColumn get strMealThumb => text().named('strMealThumb')();

}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbMeal.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables:[MealTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertMeal(MealTableCompanion data) => into(mealTable).insert(data);
  Future<List<MealTableData>> getListMeals() => select(mealTable).get();
  Future<int> updateMeal(String idMeal, MealTableCompanion data) =>
      (update(mealTable)..where((t) => t.idMeal.equals(idMeal))).write(data);
  Future<int> deleteMeal(String idMeal) =>
      (delete(mealTable)..where((t) => t.idMeal.equals(idMeal))).go();

}
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class Cockteleo extends Table {
  IntColumn get idDrink => integer().named('idDrink')();
  TextColumn get strDrink => text().named('strDrink')();
  TextColumn get strCategory => text().named('strCategory')();
  TextColumn get strAlcoholic => text().named('strAlcoholic')();
  TextColumn get strDrinkThumb => text().named('strDrinkThumb')();
  TextColumn get strInstructionsES => text().named('strInstructionsES')();
  TextColumn get dateModified => text().named('dateModified')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbfolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbfolder.path, 'dbCocktail.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [Cockteleo])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertCocktail(CockteleoCompanion data) =>
      into(cockteleo).insert(data);

  Future<List<CockteleoData>> getListCocktail() => select(cockteleo).get();

  Future<CockteleoData?> getCocktailById(int id) =>
      (select(cockteleo)..where((t) => t.idDrink.equals(id))).getSingleOrNull();

  Future<int> updateCocktail(int id, CockteleoCompanion data) =>
      (update(cockteleo)..where((t) => t.idDrink.equals(id))).write(data);

  Future<int> deleteCocktail(int id) =>
      (delete(cockteleo)..where((t) => t.idDrink.equals(id))).go();
}

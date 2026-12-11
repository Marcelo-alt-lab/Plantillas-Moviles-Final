import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class ProductTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get title => text().named('title')();
  RealColumn get price => real().named('price')();
  TextColumn get description => text().named('description')();
  TextColumn get category => text().named('category')();
  TextColumn get image => text().named('image')();
  RealColumn get rate => real().named('rate')();
  IntColumn get count => integer().named('count')();

}

LazyDatabase abrirConexion(){
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbNetStore.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [ProductTable])
class AppDatabase extends _$AppDatabase {

  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<List<ProductTableData>> getProducts() => select(productTable).get();

  Future<void> addOrIncrement(ProductTableCompanion item, int id) async {

    final existing = await (select(productTable)..where((t) => t.id.equals(id))).getSingleOrNull();

    if(existing != null){
      await (update(productTable)..where((t) => t.id.equals(id)))
          .write(ProductTableCompanion(count: Value(existing.count + 1)));
    } else {
      await into(productTable).insert(item);
    }

  }

  Future<int> deleteFromCart(int id) =>
      (delete(productTable)..where((t) => t.id.equals(id))).go();

}

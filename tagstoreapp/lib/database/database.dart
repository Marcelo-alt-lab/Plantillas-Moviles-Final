import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CartTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get title => text().named('title')();
  RealColumn get price => real().named('price')();
  TextColumn get image => text().named('image')();
  TextColumn get tags => text().named('tags')();
  IntColumn get quantity => integer().named('quantity')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbTagStore.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [CartTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<List<CartTableData>> getCart() => select(cartTable).get();

  Future<void> addOrIncrement(CartTableCompanion item, int id) async {
    final existing = await (select(cartTable)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (existing != null) {
      await (update(cartTable)..where((t) => t.id.equals(id)))
          .write(CartTableCompanion(quantity: Value(existing.quantity + 1)));
    } else {
      await into(cartTable).insert(item);
    }
  }

  Future<int> deleteFromCart(int id) =>
      (delete(cartTable)..where((t) => t.id.equals(id))).go();
}

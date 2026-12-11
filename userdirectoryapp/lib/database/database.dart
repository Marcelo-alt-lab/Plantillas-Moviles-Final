import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class UserTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text().named('name')();
  TextColumn get email => text().named('email')();
  TextColumn get street => text().named('street')();
  TextColumn get city => text().named('city')();
  TextColumn get companyName => text().named('companyName')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbUser.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [UserTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertUser(UserTableCompanion data) => into(userTable).insert(data);
  Future<List<UserTableData>> getListUsers() => select(userTable).get();
  Future<int> updateUser(int id, UserTableCompanion data) =>
      (update(userTable)..where((t) => t.id.equals(id))).write(data);
  Future<int> deleteUser(int id) =>
      (delete(userTable)..where((t) => t.id.equals(id))).go();
}

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class Posteo extends Table{
  IntColumn get id => integer().named('id')();
  IntColumn get userId => integer().named('userId')();
  TextColumn get title => text().named('title')();
  TextColumn get body => text().named('body')();
}

LazyDatabase abrirConexion(){
  return LazyDatabase(() async{
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbPost.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables:[Posteo])
class AppDatabase extends _$AppDatabase{
  AppDatabase(NativeDatabase nativeDatabase):super(abrirConexion());

  @override
  int get schemaVersion=>1;

  Future<int> insertPost(PosteoCompanion posteoCompanion) async {
    return await into(posteo).insert(posteoCompanion);
  }

  Future<List<PosteoData>> getListPost() async {
    return await select(posteo).get();
  }

  Future<PosteoData?> getPostById(int id) async {
    return await (select(posteo)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> updatePost(int id, PosteoCompanion posteoCompanion) async {
    return await (update(posteo)..where((t) => t.id.equals(id))).write(posteoCompanion);
  }

  Future<int> deletePost(int id) async {
    return await (delete(posteo)..where((t) => t.id.equals(id))).go();
  }

}
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class ListUser extends StatefulWidget {
  const ListUser({super.key});

  @override
  State<ListUser> createState() => _ListUserState();
}

class _ListUserState extends State<ListUser> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListUsers();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteUser(id);
    await _syncTotal();
  }

  void _editar(UserTableData item) {
    final txtCity = TextEditingController(text: item.city);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar Ciudad'),
        content: TextField(controller: txtCity),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              await db.updateUser(
                item.id,
                UserTableCompanion(city: dr.Value(txtCity.text)),
              );
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Usuarios Guardados (Total: $total)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<UserTableData>>(
        future: db.getListUsers(),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snap.data!;
          if (list.isEmpty) {
            return const Center(child: Text('No hay usuarios guardados'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final item = list[i];
              return Card(
                child: ListTile(
                  leading: Text('${item.id}'),
                  title: Text('${item.name} (${item.companyName})'),
                  subtitle: Text('${item.email}\n${item.street} - ${item.city}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _editar(item),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _eliminar(item.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

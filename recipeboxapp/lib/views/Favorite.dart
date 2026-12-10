import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../prefs/preferences.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {

  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }
  Future<void> _syncTotal() async {
    final lista = await db.getListRecipes();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if(mounted) setState((){});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteRecipe(id);
    await _syncTotal();
  }

  void _editar(RecipeTableData item) {
    final txtIngredientes = TextEditingController(text: item.ingredients);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Editar Ingredientes"),
        content: TextField(controller: txtIngredientes),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Cancelar")),
          ElevatedButton(
            onPressed: () async {
              await db.updateRecipe(item.id, RecipeTableCompanion(ingredients: dr.Value(txtIngredientes.text)));

              if(!ctx.mounted) return;
              Navigator.pop(ctx);
              setState((){});
              },
    child: Text("Guardar"),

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
      appBar: AppBar(title: Text("Recetas (total: $total)")),
      body: FutureBuilder<List<RecipeTableData>>(
        future: db.getListRecipes(),
        builder: (context, snap) {
          if(!snap.hasData) return Center(child: CircularProgressIndicator());
          final list = snap.data!;

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i){
              final item = list[i];
              return ListTile(
                leading: Text("${item.id}"),
                title: Text(item.name),
                subtitle: Text("Ingredientes: ${item.ingredients}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: Icon(Icons.edit), onPressed: () => _editar(item)),
                    IconButton(icon: Icon(Icons.delete), onPressed: () => _eliminar(item.id)),

                  ],
                ),

              );

            },
          );

        },
      ),

    );
  }
}


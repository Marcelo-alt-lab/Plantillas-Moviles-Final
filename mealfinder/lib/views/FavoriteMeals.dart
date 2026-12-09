import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class FavoriteMeals extends StatefulWidget {
  const FavoriteMeals({super.key});

  @override
  State<FavoriteMeals> createState() => _FavoriteMealsState();
}

class _FavoriteMealsState extends State<FavoriteMeals> {

  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListMeals();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState((){});
  }

  Future<void> _eliminar(String id) async {
    await db.deleteMeal(id);
    await _syncTotal();
  }

  void _editar(MealTableData meal) {
    final txtCategory = TextEditingController(text: meal.strCategory);

    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text("Editar"),
          content: TextField(controller: txtCategory),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Cancelar")),
            ElevatedButton(
                onPressed: () async {
                  await db.updateMeal(meal.idMeal, MealTableCompanion(strCategory: dr.Value(txtCategory.text)));
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  setState((){});
                },
child: Text("Guardar"),
),],),);
  }

  Widget _buildCard(MealTableData meal) {
    return Card(
      child: Row(
        children: [
          Image.network(meal.strMealThumb, width: 60, height: 60, fit: BoxFit.cover),

          SizedBox(width: 10),

          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.strMeal, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(meal.strCategory),
                ],
              ),
          ),

          IconButton(icon: Icon(Icons.edit), onPressed: () => _editar(meal)),
          IconButton(icon: Icon(Icons.delete), onPressed: () => _eliminar(meal.idMeal)),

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

      appBar: AppBar(title: Text("Saved")),

      body: Column(
        children: [
          Expanded(
              child: FutureBuilder<List<MealTableData>>(
                future: db.getListMeals(),
                builder: (context, snap) {
                  if (!snap.hasData) return const Center(child: CircularProgressIndicator());

                  final list = snap.data!;

                  return ListView.builder(
                    itemCount: list.length,
                      itemBuilder: (_, i) => _buildCard(list[i]),
                  );

                },
              ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text("Total registrados: $total", style: const TextStyle(fontWeight: FontWeight.bold)),

          ),

        ],
      ),

    );
  }
}


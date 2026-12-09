import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Meal.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class SearchMeals extends StatefulWidget {
  const SearchMeals({super.key});

  @override
  State<SearchMeals> createState() => _SearchMealsState();
}

class _SearchMealsState extends State<SearchMeals> {

  final txtQuery = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  Future<List<Meal>>? _futureItems;

  Future<void> _guardar(Meal meal) async {
    await db.insertMeal(MealTableCompanion(
      idMeal: dr.Value(meal.idMeal),
      strMeal: dr.Value(meal.strMeal),
      strCategory: dr.Value(meal.strCategory),
      strArea: dr.Value(meal.strArea),
      strMealThumb: dr.Value(meal.strMealThumb),

    ));

    final lista = await db.getListMeals();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Guardado")));

  }

  Widget _buildItem(Meal meal) {
    return Card(
      child: ListTile(
        leading: Image.network(meal.strMealThumb,  width: 55, height: 55, fit: BoxFit.cover),
        title: Text(meal.strMeal),
        subtitle: Text(meal.strCategory),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: () => _guardar(meal),
        ),
      ),
    );
  }

  @override
  void dispose() {
    txtQuery.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search')),
      body: Padding(
          padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: TextField(controller: txtQuery, decoration: const InputDecoration(hintText: "Buscar"),)),
                ElevatedButton(
                    onPressed: (){
                      setState((){
                        _futureItems = Service.searchMeal(txtQuery.text.trim());
                      });
                    },
                  child: Text("Buscar"),
            ),
          ],
        ),

        SizedBox(height: 12),

        Expanded(
        child: FutureBuilder<List<Meal>> (
    future: _futureItems,
    builder: (context, snapshot) {
      if (_futureItems == null) return const Center(child: Text("Realice una busquea"));
      if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
      final items = snapshot.data!;
      return ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => _buildItem(items[i]),
      );
    },
  ),
 ),
],
        ),

      ),
    );
  }
}


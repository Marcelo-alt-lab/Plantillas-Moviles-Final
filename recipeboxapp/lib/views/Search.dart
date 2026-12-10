import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Recipe.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../prefs/preferences.dart';
import 'Favorite.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {

  final txtId = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  late Future<Recipe> _futureRecipe;
  int total = 0;

  @override
  void initState() {
    super.initState();
    _futureRecipe = Service.queryRecipe(1);
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _guardar(Recipe recipe) async {
    await db.insertRecipe(RecipeTableCompanion(
      id: dr.Value(recipe.id),
      name: dr.Value(recipe.name),
      cuisine: dr.Value(recipe.cuisine),
      difficulty: dr.Value(recipe.difficulty),
      image: dr.Value(recipe.image),
      ingredients: dr.Value(recipe.ingredients.join(', ')),

    ));

    final lista = await db.getListRecipes();

    await Preferences.saveTotalItems(lista.length);

    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const Favorite()));
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recetas (total: $total)")),
      body: Padding(
          padding: EdgeInsets.all(16),
        child: FutureBuilder<Recipe>(
          future: _futureRecipe,
          builder: (context, snap) {
            if(!snap.hasData) return Center(child: CircularProgressIndicator());
            final recipe = snap.data!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: txtId, decoration: InputDecoration(hintText: "Ingrese Id")),

                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () => setState((){
                    _futureRecipe = Service.queryRecipe(int.parse(txtId.text.trim()));
                  }),
                  child: Text("Consultar"),
                ),

                SizedBox(height: 16),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.network("${recipe.image}", height: 30, width: 30),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Name: ${recipe.name}"),
                        Text("cuisine: ${recipe.cuisine}"),
                        Text("difficulty: ${recipe.difficulty}"),
                        Text("ingredients: "), ...recipe.ingredients.map((ingredient) => Text("- $ingredient")),

                      ],
                    )

                  ],
                ),

                SizedBox(height: 16),

                ElevatedButton(onPressed: ()=> _guardar(recipe), child: Text("Grabar")),

              ],
            );

          },
        ),
      ),

    );
  }
}

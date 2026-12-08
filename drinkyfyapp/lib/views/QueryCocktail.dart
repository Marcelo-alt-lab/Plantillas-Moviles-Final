import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Cocktail.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class QueryCocktail extends StatefulWidget {
  const QueryCocktail({super.key});

  @override
  State<QueryCocktail> createState() => _QueryCocktailState();
}

class _QueryCocktailState extends State<QueryCocktail> {
  final txtQuery = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  Future<List<Cocktail>>? _futureItems;

  Future<void> _guardarItem(Cocktail item) async {
    await db.insertCocktail(
      CockteleoCompanion(
        idDrink: dr.Value(item.idDrink),
        strDrink: dr.Value(item.strDrink),
        strCategory: dr.Value(item.strCategory),
        strAlcoholic: dr.Value(item.strAlcoholic),
        strDrinkThumb: dr.Value(item.strDrinkThumb),
        strInstructionsES: dr.Value(item.strInstructionsES),
        dateModified: dr.Value(item.dateModified),
      ),
    );
    final lista = await db.getListCocktail();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Guardado en favoritos')),
    );
  }

  Widget _buildItem(Cocktail item) {
    return Card(
      child: ListTile(
        leading: Image.network(
          item.strDrinkThumb,
          width: 55,
          height: 55,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.local_bar),
        ),
        title: Text('${item.strDrink} (${item.strCategory})'),
        subtitle: Text(
          item.strInstructionsES,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.purple),
          onPressed: () => _guardarItem(item),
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
      appBar: AppBar(
        title: const Text('Find Cocktails'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: txtQuery,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Nombre del cocktail (ej: margarita)',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => setState(() {
                    _futureItems = Service.queryCocktail(txtQuery.text.trim());
                  }),
                  child: const Text('Buscar'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _futureItems == null
                  ? const Center(child: Text('Realice una búsqueda'))
                  : FutureBuilder<List<Cocktail>>(
                      future: _futureItems,
                      builder: (context, snap) {
                        if (snap.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        if (snap.hasError) {
                          return Center(child: Text('Error: ${snap.error}'));
                        }
                        final items = snap.data ?? [];
                        if (items.isEmpty) {
                          return const Center(child: Text('Sin resultados'));
                        }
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

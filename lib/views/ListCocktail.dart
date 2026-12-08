import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class ListCocktail extends StatefulWidget {
  const ListCocktail({super.key});

  @override
  State<ListCocktail> createState() => _ListCocktailState();
}

class _ListCocktailState extends State<ListCocktail> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListCocktail();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteCocktail(id);
    await _syncTotal();
  }

  Widget _buildCard(CockteleoData item) {
    final esAlcoholico = item.strAlcoholic.toLowerCase() == 'alcoholic';
    return Card(
      child: ListTile(
        leading: Image.network(
          item.strDrinkThumb,
          width: 55,
          height: 55,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.local_bar),
        ),
        title: Text('#${item.idDrink} - ${item.strDrink}'),
        subtitle: Text('${item.strAlcoholic}\nModificado: ${item.dateModified}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              esAlcoholico ? Icons.wine_bar : Icons.no_drinks,
              color: esAlcoholico ? Colors.deepPurple : Colors.green,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _eliminar(item.idDrink),
            ),
          ],
        ),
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
        title: Text('Favorite Cocktails (Total: $total)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<CockteleoData>>(
        future: db.getListCocktail(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snap.data!;
          if (list.isEmpty) {
            return const Center(child: Text('No hay favoritos guardados'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) => _buildCard(list[i]),
          );
        },
      ),
    );
  }
}

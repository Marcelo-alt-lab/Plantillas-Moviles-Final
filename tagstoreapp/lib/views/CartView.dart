import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _eliminar(int id) async {
    await db.deleteFromCart(id);
    final cart = await db.getCart();
    await Preferences.saveTotalItems(cart.length);
    if (mounted) setState(() {});
  }

  Widget _buildCartItem(CartTableData item) {
    return Card(
      child: ListTile(
        leading: Image.network(item.image, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '\$${item.price.toStringAsFixed(2)}  |  Cant: ${item.quantity}\nTags: ${item.tags}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _eliminar(item.id),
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
        title: const Text('Carrito'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<CartTableData>>(
        future: db.getCart(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          final totalPagar =
              list.fold<double>(0.0, (sum, e) => sum + (e.price * e.quantity));
          return Column(
            children: [
              Expanded(
                child: list.isEmpty
                    ? const Center(child: Text('El carrito está vacío'))
                    : ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (_, i) => _buildCartItem(list[i]),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Total a pagar: \$${totalPagar.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

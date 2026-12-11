import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Product.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class Carrito extends StatefulWidget {
  const Carrito({super.key});

  @override
  State<Carrito> createState() => _CarritoState();
}

class _CarritoState extends State<Carrito> {

  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _eliminar(int id) async {
    await db.deleteFromCart(id);
    final cart = await db.getProducts();
    await Preferences.saveTotalItems(cart.length);
    if(mounted) setState((){});
  }

  Widget _buildCartItem(ProductTableData item) {
    return Card(
      child: ListTile(
        leading: Image.network(item.image, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(item.title),
        subtitle: Text("${item.price.toStringAsFixed(2)} | Cat: ${item.count}"),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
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
      appBar: AppBar(title: Text("Carrito de compras")),
      body: FutureBuilder<List<ProductTableData>> (
        future: db.getProducts(),
        builder: (context, snap) {
          if(!snap.hasData) return Center(child: CircularProgressIndicator());
          final list = snap.data!;
          final totalPagar = list.fold<double>(0.0, (sum, e) => sum + (e.price * e.count));

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) => _buildCartItem(list[i]),
                ),
              ),
              Padding(padding: EdgeInsets.all(16),
              child: Text("Total a pagar: ${totalPagar.toStringAsFixed(2)}"),
              )

            ],
          );

        },

      ),
    );
  }
}


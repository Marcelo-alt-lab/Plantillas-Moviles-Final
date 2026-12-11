import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Product.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class Detalle extends StatefulWidget {
  final Product product;
  const Detalle({super.key, required this.product});

  @override
  State<Detalle> createState() => _DetalleState();
}

class _DetalleState extends State<Detalle> {

  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _agregarAlCarrito() async {
    final p = widget.product;

    await db.addOrIncrement(
    ProductTableCompanion(
      id: dr.Value(p.id),
      title: dr.Value(p.title),
      price: dr.Value(p.price),
      description: dr.Value(p.description),
      category: dr.Value(p.category),
      image: dr.Value(p.image),
      rate: dr.Value(p.rating.rate),
      count: dr.Value(1),
    ),
    p.id);

    final cart = await db.getProducts();
    await Preferences.saveTotalItems(cart.length);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Agregado al carrito')),
    );

  }

  @override
  void dispose() {
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return Scaffold(
      appBar: AppBar(title: Text("Detalle del Producto")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(p.image, height: 180)),

            SizedBox(height: 16),

            Text(p.title),
            Text("Precio: ${p.price.toStringAsFixed(2)}"),
            Text("Categoria: ${p.category}"),
            Text("Rating: ${p.rating.rate} (${p.rating.count} votos)" ),

            SizedBox(height: 10),

            Text(p.description),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: _agregarAlCarrito,
              child: Text("Agregar al Carrito"),
            ),

          ],

        ),

      ),
    );
  }
}

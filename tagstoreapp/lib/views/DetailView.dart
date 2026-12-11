import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Product.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class DetailView extends StatefulWidget {
  final Product product;
  const DetailView({super.key, required this.product});

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _agregarAlCarrito() async {
    final p = widget.product;
    await db.addOrIncrement(
      CartTableCompanion(
        id: dr.Value(p.id),
        title: dr.Value(p.title),
        price: dr.Value(p.price),
        image: dr.Value(p.image),
        tags: dr.Value(p.tags.join(', ')),
        quantity: const dr.Value(1),
      ),
      p.id,
    );
    final cart = await db.getCart();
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
      appBar: AppBar(
        title: const Text('Detalle'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(p.image, height: 180)),
            const SizedBox(height: 16),
            Text(p.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Precio: \$${p.price.toStringAsFixed(2)}'),
            Text('Categoría: ${p.category}'),
            const SizedBox(height: 8),
            const Text('Tags:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...p.tags.map((tag) => Text('- $tag')),
            const SizedBox(height: 10),
            Text(p.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _agregarAlCarrito,
              child: const Text('Agregar al carrito'),
            ),
          ],
        ),
      ),
    );
  }
}

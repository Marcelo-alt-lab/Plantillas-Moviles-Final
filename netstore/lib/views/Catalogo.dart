import 'package:flutter/material.dart';
import '../api/Product.dart';
import '../api/Service.dart';
import 'Detalle.dart';

class Catalogo extends StatefulWidget {
  const new({super.key});

  @override
  State<Catalogo> createState() => _CatalogoState();
}

class _CatalogoState extends State<Catalogo> {

  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();

    _futureProducts = Service.getProducts();
  }

  Widget _buildProduct(Product p) {
    return Card(
      child: ListTile(
        leading: Image.network(p.image, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(p.title),
        subtitle: Text("${p.price.toStringAsFixed(2)}"),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => Detalle(product: p)),
        ),
      ),

    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Productos")),
      body: FutureBuilder<List<Product>> (
        future: _futureProducts,
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return Center(child: CircularProgressIndicator());
          final items = snap.data!;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => _buildProduct(items[i]),
          );

        },
      ),
    );
  }
}
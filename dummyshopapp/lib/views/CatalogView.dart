import 'package:flutter/material.dart';
import '../api/Product.dart';
import '../api/Service.dart';
import 'DetailView.dart';

class CatalogView extends StatefulWidget {
  const CatalogView({super.key});

  @override
  State<CatalogView> createState() => _CatalogViewState();
}

class _CatalogViewState extends State<CatalogView> {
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
        title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailView(product: p)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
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

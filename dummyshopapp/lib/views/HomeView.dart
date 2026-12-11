import 'package:flutter/material.dart';
import 'CatalogView.dart';
import 'CartView.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;

  Widget _homeBody() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DummyShop'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://picsum.photos/300/180',
              height: 180,
              errorBuilder: (_, __, ___) => const Icon(Icons.store, size: 100),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => _index = 1),
              child: const Text('Productos'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => setState(() => _index = 2),
              child: const Text('Carrito'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pantallas = [_homeBody(), const CatalogView(), const CartView()];
    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.purple,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Productos'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
        ],
      ),
    );
  }
}

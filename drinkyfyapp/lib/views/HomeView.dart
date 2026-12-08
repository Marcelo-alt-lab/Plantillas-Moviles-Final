import 'package:flutter/material.dart';
import 'ListCocktail.dart';
import 'QueryCocktail.dart';

class Homeview extends StatefulWidget {
  const Homeview({super.key});

  @override
  State<Homeview> createState() => _HomeviewState();
}

class _HomeviewState extends State<Homeview> {
  int _indiceActual = 0;

  Widget _contenidoHome() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://tse2.mm.bing.net/th/id/OIP.hBk5OHFBpK4MURKBbxaMcAHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
              height: 180,
              errorBuilder: (_, __, ___) => const Icon(Icons.local_bar, size: 100),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => setState(() => _indiceActual = 1),
              child: const Text('Find cocktails'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => _indiceActual = 2),
              child: const Text('Favorite cocktails'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pantallas = [
      _contenidoHome(),
      const QueryCocktail(),
      const ListCocktail(),
    ];

    return Scaffold(
      body: pantallas[_indiceActual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        selectedItemColor: Colors.purple,
        onTap: (index) => setState(() => _indiceActual = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Saved'),
        ],
      ),
    );
  }
}

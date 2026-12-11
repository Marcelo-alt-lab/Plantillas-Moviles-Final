import 'package:flutter/material.dart';
import 'views/Catalogo.dart';
import 'views/Carrito.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainTabs(),
    );
  }
}

class MainTabs extends StatefulWidget{
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();

}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = [Catalogo(), Carrito()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.store), label:"Productos"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label:"Carrito"),

          ]
      ),

    );
  }

}

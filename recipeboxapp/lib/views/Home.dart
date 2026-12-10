import 'package:flutter/material.dart';
import 'Favorite.dart';
import 'Search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _index = 0;

  Widget _homebody(){
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Image.network('https://picsum.photos/300/180', height: 180),
           SizedBox(height: 20),

         ],
        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    final pantallas = [_homebody(), Search(), Favorite()];

    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "Favorites"),

          ]
      ),
    );
  }
}

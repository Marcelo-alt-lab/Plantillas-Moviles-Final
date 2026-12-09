import 'package:flutter/material.dart';
import 'package:mealfinder/views/FavoriteMeals.dart';
import 'package:mealfinder/views/SearchMeals.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _index = 0;

  Widget _homeBody(){
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://th.bing.com/th/id/R.75219c7cd4ee49fbb18864d5630e44e3?rik=%2fVs%2fCj2NEYPVRw&riu=http%3a%2f%2fnu.concerncenter.com%2fassets%2fuploads%2fresource_photos%2f1696522386_151f34f3f52acefe7f33.png&ehk=ABi%2fjN3pNmb2ZSZb1iUQyVsviAyxyIVIkV7c3oG32gY%3d&risl=&pid=ImgRaw&r=0', height: 180),
            SizedBox( height: 20),



          ],
        ),
      ),
    );

  }

  @override
  Widget build(BuildContext context) {

    final pantallas = [_homeBody(), SearchMeals(), FavoriteMeals()];

    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Saved'),

          ]
      ),
    );
  }
}

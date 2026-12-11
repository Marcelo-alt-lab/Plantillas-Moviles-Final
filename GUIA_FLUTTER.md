# Repositorio de Referencia Flutter (Copy-Paste por Tipo de API)

Código completo, simple y sin anidaciones innecesarias. Organizado por el tipo de JSON que devuelve la API, con variante **Sin BLoC** y **Con BLoC**, además de **Vistas Simples (2 pantallas)** y **Con Home (3 pantallas)**.

## Índice
- [Base Común (Carpetas, `pubspec.yaml`, `build_runner`, `Preferences`)](#base-común)
- **BLOQUE A — Búsqueda + Guardar + Lista (Casos 1 al 4)**
  - [Caso 1: API Objeto Simple (`{id, title, body}`)](#caso-1-api-objeto-simple)
    - [1.1 Sin BLoC](#11-sin-bloc-objeto-simple) ([1.1.1 — 2 Pantallas](#111-2-pantallas-caso-1) | [1.1.2 — 3 Pantallas con Home](#112-3-pantallas-con-home-caso-1))
    - [1.2 Con BLoC](#12-con-bloc-objeto-simple) ([1.2.1 / 1.2.2](#12-con-bloc-objeto-simple))
  - [Caso 2: API Lista de Objetos (`{"drinks": [...]}` con Imagen)](#caso-2-api-lista-de-objetos)
    - [2.1 Sin BLoC](#21-sin-bloc-lista-de-objetos) ([2.1.1 — 2 Pantallas](#211-2-pantallas-caso-2) | [2.1.2 — 3 Pantallas con Home](#212-3-pantallas-con-home-caso-2))
    - [2.2 Con BLoC](#22-con-bloc-lista-de-objetos) ([2.2.1 / 2.2.2](#22-con-bloc-lista-de-objetos))
  - [Caso 3: API Objeto con Arreglo Simple (`{name, actors: [...]}`)](#caso-3-api-objeto-con-arreglo-simple)
    - [3.1 Sin BLoC](#31-sin-bloc-objeto-con-arreglo) ([3.1.1 — 2 Pantallas](#311-2-pantallas-caso-3) | [3.1.2 — 3 Pantallas con Home](#312-3-pantallas-con-home-caso-3))
    - [3.2 Con BLoC](#32-con-bloc-objeto-con-arreglo)
  - [Caso 4 (Sorpresa): API Objeto dentro de Objeto (`{name, address: {street, city}}`)](#caso-4-sorpresa-api-objeto-dentro-de-objeto)
    - [4.1 Sin BLoC](#41-sin-bloc-objeto-anidado) ([4.1.1 — 2 Pantallas](#411-2-pantallas-caso-4) | [4.1.2 — 3 Pantallas con Home](#412-3-pantallas-con-home-caso-4))
    - [4.2 Con BLoC](#42-con-bloc-objeto-anidado)
- **BLOQUE B — Catálogo Directo + Detalle + Carrito con Cantidad y Total (Casos 5 al 8, estilo NetStore)**
  - [Caso 5: Catálogo + Detalle + Carrito — API Objetos Planos](#caso-5-catálogo--detalle--carrito--api-objetos-planos)
    - [5.1 Sin BLoC](#51-sin-bloc-catálogo-plano) ([5.1.1 — 2 Pestañas + Detalle](#511-2-pestañas--detalle-caso-5) | [5.1.2 — Con Home](#512-con-home-caso-5))
    - [5.2 Con BLoC](#52-con-bloc-catálogo-plano)
  - [Caso 6: Catálogo + Detalle + Carrito — API Lista Envuelta (`{"products": [...]}`)](#caso-6-catálogo--detalle--carrito--api-lista-envuelta)
    - [6.1 Sin BLoC](#61-sin-bloc-lista-envuelta) ([6.1.1 — 2 Pestañas + Detalle](#611-2-pestañas--detalle-caso-6) | [6.1.2 — Con Home](#612-con-home-caso-6))
    - [6.2 Con BLoC](#62-con-bloc-lista-envuelta)
  - [Caso 7: Catálogo + Detalle + Carrito — API con Arreglo Simple (`tags: [...]`)](#caso-7-catálogo--detalle--carrito--api-con-arreglo-simple)
    - [7.1 Sin BLoC](#71-sin-bloc-catálogo-con-arreglo) ([7.1.1 — 2 Pestañas + Detalle](#711-2-pestañas--detalle-caso-7) | [7.1.2 — Con Home](#712-con-home-caso-7))
    - [7.2 Con BLoC](#72-con-bloc-catálogo-con-arreglo)
  - [Caso 8 (NetStore / Sorpresa): Catálogo + Detalle + Carrito — API Objeto Anidado (`rating: {rate, count}`)](#caso-8-netstore--sorpresa-catálogo--detalle--carrito--api-objeto-anidado)
    - [8.1 Sin BLoC](#81-sin-bloc-netstore) ([8.1.1 — 2 Pestañas + Detalle](#811-2-pestañas--detalle-caso-8) | [8.1.2 — Con Home](#812-con-home-caso-8))
    - [8.2 Con BLoC](#82-con-bloc-netstore)
- [Opcionales / Notas de Estudio](#opcionales--notas-de-estudio)

---

## Base Común

### Estructura de carpetas (`lib/`)
```text
lib/
├── api/            # Modelo + Service.dart
├── bloc/           # (Solo si piden BLoC: *_event.dart, *_state.dart, *_bloc.dart)
├── database/       # database.dart + database.g.dart (auto-generado)
├── pref/           # preferences.dart
├── views/          # Pantallas (HomeView, Query/Search, List/Saved)
└── main.dart
```

### Dependencias (`pubspec.yaml`)
```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.6.0
  drift: ^1.0.0
  sqlite3_flutter_libs: ^0.5.0
  path_provider: ^2.0.0
  path: ^1.8.0
  shared_preferences: ^2.5.6
  flutter_bloc: ^8.1.6   # Solo si usas BLoC

dev_dependencies:
  flutter_test:
    sdk: flutter
  drift_dev: ^1.0.0
  build_runner: ^2.1.11
```

### Comandos clave
```bash
flutter pub get
flutter packages pub run build_runner build
flutter clean   # Antes de comprimir el .zip de entrega
```

### `lib/pref/preferences.dart` (igual para todos los casos)
```dart
import 'package:shared_preferences/shared_preferences.dart';

class Preferences {
  static const String _keyTotalItems = 'total_items';

  static Future<void> saveTotalItems(int total) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTotalItems, total);
  }

  static Future<int> getTotalItems() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyTotalItems) ?? 0;
  }
}
```

---

## Caso 1: API Objeto Simple

**JSON ejemplo:**
```json
{ "userId": 1, "id": 1, "title": "Hola", "body": "Texto de prueba" }
```

### 1.1 Sin BLoC (Objeto Simple)

#### `lib/api/Post.dart`
```dart
class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({required this.userId, required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] ?? 0,
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Post.dart';

class Service {
  static String URL_BASE = "https://jsonplaceholder.typicode.com/posts";

  static Future<Post> queryPost(String id) async {
    final response = await http.get(Uri.parse("$URL_BASE/$id"));
    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class Posteo extends Table {
  IntColumn get id => integer().named('id')();
  IntColumn get userId => integer().named('userId')();
  TextColumn get title => text().named('title')();
  TextColumn get body => text().named('body')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbPost.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [Posteo])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertPost(PosteoCompanion data) => into(posteo).insert(data);
  Future<List<PosteoData>> getListPost() => select(posteo).get();
  Future<int> updatePost(int id, PosteoCompanion data) =>
      (update(posteo)..where((t) => t.id.equals(id))).write(data);
  Future<int> deletePost(int id) =>
      (delete(posteo)..where((t) => t.id.equals(id))).go();
}
```

#### 1.1.1 — 2 Pantallas (Caso 1)
##### `lib/main.dart` (2 pantallas + BottomBar opcional)
```dart
import 'package:flutter/material.dart';
import 'views/QueryPost.dart';
import 'views/ListPost.dart';
import 'views/HomeView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QueryPost(), // Usar MainTabs() para BottomBar o HomeView() para 3 pantallas
    );
  }
}

// --- Aquí empieza el BottomNavigationBar (2 pantallas) ---
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [QueryPost(), ListPost()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
  }
}
// --- Aquí termina el BottomNavigationBar (2 pantallas) ---
```

#### 1.1.2 — 3 Pantallas con Home (Caso 1)
En `main.dart`, cambia `home: const QueryPost()` por `home: const HomeView()`.

##### `lib/views/HomeView.dart` (3 pantallas)
```dart
import 'package:flutter/material.dart';
import 'QueryPost.dart';
import 'ListPost.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // --- Aquí empieza el estado del BottomNavigationBar ---
  int _index = 0;
  // --- Aquí termina el estado del BottomNavigationBar ---

  Widget _homeBody() {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://picsum.photos/300/180', height: 180),
            const SizedBox(height: 20),
            // --- Aquí empieza la navegación con botones ---
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QueryPost())),
              child: const Text('Consultar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListPost())),
              child: const Text('Guardados'),
            ),
            // --- Aquí termina la navegación con botones ---
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BottomNavigationBar (3 pantallas) ---
    final pantallas = [_homeBody(), const QueryPost(), const ListPost()];
    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
    // --- Aquí termina el BottomNavigationBar (3 pantallas) ---
  }
}
```

#### `lib/views/QueryPost.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Post.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';
import 'ListPost.dart';

class QueryPost extends StatefulWidget {
  const QueryPost({super.key});

  @override
  State<QueryPost> createState() => _QueryPostState();
}

class _QueryPostState extends State<QueryPost> {
  final txtId = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  late Future<Post> _futurePost;
  int total = 0;

  @override
  void initState() {
    super.initState();
    _futurePost = Service.queryPost('1');
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _guardar(Post post) async {
    await db.insertPost(PosteoCompanion(
      id: dr.Value(post.id),
      userId: dr.Value(post.userId),
      title: dr.Value(post.title),
      body: dr.Value(post.body),
    ));
    final lista = await db.getListPost();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListPost()));
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Consulta (Total: $total)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<Post>(
          future: _futurePost,
          builder: (context, snap) {
            if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final post = snap.data!;
            return Column(
              children: [
                TextField(controller: txtId, decoration: const InputDecoration(hintText: 'Ingrese Id')),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => setState(() {
                    _futurePost = Service.queryPost(txtId.text);
                  }),
                  child: const Text('Consultar'),
                ),
                const SizedBox(height: 16),
                Text('ID: ${post.id}'),
                Text('Title: ${post.title}'),
                Text('Body: ${post.body}'),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () => _guardar(post), child: const Text('Grabar')),
                TextButton(
                  onPressed: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListPost()));
                    _cargarTotal();
                  },
                  child: const Text('Ver Guardados'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
```

#### `lib/views/ListPost.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class ListPost extends StatefulWidget {
  const ListPost({super.key});

  @override
  State<ListPost> createState() => _ListPostState();
}

class _ListPostState extends State<ListPost> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListPost();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deletePost(id);
    await _syncTotal();
  }

  void _editar(PosteoData item) {
    final txtTitle = TextEditingController(text: item.title);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar'),
        content: TextField(controller: txtTitle),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              await db.updatePost(item.id, PosteoCompanion(title: dr.Value(txtTitle.text)));
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Guardar'),
          ),
        ],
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
      appBar: AppBar(title: Text('Guardados (Total: $total)')),
      body: FutureBuilder<List<PosteoData>>(
        future: db.getListPost(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final item = list[i];
              return ListTile(
                leading: Text('${item.id}'),
                title: Text(item.title),
                subtitle: Text(item.body),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _editar(item)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => _eliminar(item.id)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```

### 1.2 Con BLoC (Objeto Simple)

#### `lib/bloc/post_event.dart`
```dart
abstract class PostEvent {}
class BuscarPostEvent extends PostEvent {
  final String id;
  BuscarPostEvent(this.id);
}
```

#### `lib/bloc/post_state.dart`
```dart
import '../api/Post.dart';

abstract class PostState {}
class PostInitial extends PostState {}
class PostLoading extends PostState {}
class PostLoaded extends PostState {
  final Post post;
  PostLoaded(this.post);
}
class PostError extends PostState {
  final String mensaje;
  PostError(this.mensaje);
}
```

#### `lib/bloc/post_bloc.dart`
```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/Service.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc() : super(PostInitial()) {
    on<BuscarPostEvent>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await Service.queryPost(event.id);
        emit(PostLoaded(post));
      } catch (e) {
        emit(PostError(e.toString()));
      }
    });
  }
}
```

#### `lib/main.dart` (Con BLoC)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/post_bloc.dart';
import 'bloc/post_event.dart';
import 'views/QueryPost.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BlocProvider ---
    return BlocProvider(
      create: (_) => PostBloc()..add(BuscarPostEvent('1')),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: QueryPost(),
      ),
    );
    // --- Aquí termina el BlocProvider ---
  }
}
```

#### `lib/views/QueryPost.dart` (Con BLoC)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Post.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';
import '../database/database.dart';
import '../pref/preferences.dart';
import 'ListPost.dart';

class QueryPost extends StatefulWidget {
  const QueryPost({super.key});

  @override
  State<QueryPost> createState() => _QueryPostState();
}

class _QueryPostState extends State<QueryPost> {
  final txtId = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _guardar(Post post) async {
    await db.insertPost(PosteoCompanion(
      id: dr.Value(post.id),
      userId: dr.Value(post.userId),
      title: dr.Value(post.title),
      body: dr.Value(post.body),
    ));
    final lista = await db.getListPost();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListPost()));
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Consulta BLoC (Total: $total)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: txtId, decoration: const InputDecoration(hintText: 'Ingrese Id')),
            const SizedBox(height: 12),
            // --- Aquí empieza el disparo de evento BLoC ---
            ElevatedButton(
              onPressed: () => context.read<PostBloc>().add(BuscarPostEvent(txtId.text)),
              child: const Text('Consultar'),
            ),
            // --- Aquí termina el disparo de evento BLoC ---
            const SizedBox(height: 16),

            // --- Aquí empieza el BlocBuilder ---
            BlocBuilder<PostBloc, PostState>(
              builder: (context, state) {
                if (state is PostLoading) return const CircularProgressIndicator();
                if (state is PostError) return Text(state.mensaje);
                if (state is PostLoaded) {
                  final post = state.post;
                  return Column(
                    children: [
                      Text('ID: ${post.id}'),
                      Text('Title: ${post.title}'),
                      Text('Body: ${post.body}'),
                      ElevatedButton(onPressed: () => _guardar(post), child: const Text('Grabar')),
                    ],
                  );
                }
                return const Text('Ingrese un ID');
              },
            ),
            // --- Aquí termina el BlocBuilder ---

            TextButton(
              onPressed: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListPost()));
                _cargarTotal();
              },
              child: const Text('Ver Guardados'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## Caso 2: API Lista de Objetos

**JSON ejemplo (tipo Drinkyfy / CocktailDB):**
```json
{
  "drinks": [
    { "idDrink": "11007", "strDrink": "Margarita", "strCategory": "Cocktail", "strDrinkThumb": "https://..." }
  ]
}
```

### 2.1 Sin BLoC (Lista de Objetos)

#### `lib/api/Item.dart`
```dart
class Item {
  final int id;
  final String name;
  final String description;
  final String imageUrl;

  Item({required this.id, required this.name, required this.description, required this.imageUrl});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: int.tryParse(json['idDrink'].toString()) ?? 0,
      name: json['strDrink'] ?? '',
      description: json['strCategory'] ?? '',
      imageUrl: json['strDrinkThumb'] ?? '',
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Item.dart';

class Service {
  static String URL_BASE = "https://www.thecocktaildb.com/api/json/v1/1/search.php?s=";

  static Future<List<Item>> searchItems(String query) async {
    final response = await http.get(Uri.parse("$URL_BASE$query"));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded is List ? decoded : (decoded['drinks'] ?? []);
      return list.map((e) => Item.fromJson(e)).toList();
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class ItemTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text().named('name')();
  TextColumn get description => text().named('description')();
  TextColumn get imageUrl => text().named('imageUrl')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbItems.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [ItemTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertItem(ItemTableCompanion data) => into(itemTable).insert(data);
  Future<List<ItemTableData>> getListItems() => select(itemTable).get();
  Future<int> updateItem(int id, ItemTableCompanion data) =>
      (update(itemTable)..where((t) => t.id.equals(id))).write(data);
  Future<int> deleteItem(int id) =>
      (delete(itemTable)..where((t) => t.id.equals(id))).go();
}
```

#### 2.1.1 — 2 Pantallas (Caso 2)
##### `lib/main.dart` (2 pantallas Simple / BottomBar)
```dart
import 'package:flutter/material.dart';
import 'views/HomeView.dart';
import 'views/SearchView.dart';
import 'views/SavedView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(), // Usar SearchView() para 2 pantallas simples o MainTabs() para 2 tabs
    );
  }
}

// --- Aquí empieza el BottomNavigationBar (2 pantallas) ---
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [SearchView(), SavedView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Saved'),
        ],
      ),
    );
  }
}
// --- Aquí termina el BottomNavigationBar (2 pantallas) ---
```

#### 2.1.2 — 3 Pantallas con Home (Caso 2)
En `main.dart`, usa `home: const HomeView()`.

##### `lib/views/HomeView.dart` (3 pantallas)
```dart
import 'package:flutter/material.dart';
import 'SearchView.dart';
import 'SavedView.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // --- Aquí empieza el estado del BottomNavigationBar ---
  int _index = 0;
  // --- Aquí termina el estado del BottomNavigationBar ---

  Widget _homeBody() {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://picsum.photos/300/180', height: 180),
            const SizedBox(height: 20),
            // --- Aquí empieza la navegación con botones ---
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchView())),
              child: const Text('Search'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SavedView())),
              child: const Text('Saved'),
            ),
            // --- Aquí termina la navegación con botones ---
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BottomNavigationBar (3 pantallas) ---
    final pantallas = [_homeBody(), const SearchView(), const SavedView()];
    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Saved'),
        ],
      ),
    );
    // --- Aquí termina el BottomNavigationBar (3 pantallas) ---
  }
}
```

#### `lib/views/SearchView.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Item.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final txtQuery = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  Future<List<Item>>? _futureItems;

  Future<void> _guardar(Item item) async {
    await db.insertItem(ItemTableCompanion(
      id: dr.Value(item.id),
      name: dr.Value(item.name),
      description: dr.Value(item.description),
      imageUrl: dr.Value(item.imageUrl),
    ));
    final lista = await db.getListItems();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Guardado')));
  }

  Widget _buildItem(Item item) {
    return Card(
      child: ListTile(
        leading: Image.network(item.imageUrl, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(item.name),
        subtitle: Text(item.description),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: () => _guardar(item),
        ),
      ),
    );
  }

  @override
  void dispose() {
    txtQuery.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: TextField(controller: txtQuery, decoration: const InputDecoration(hintText: 'Buscar'))),
                ElevatedButton(
                  onPressed: () => setState(() {
                    _futureItems = Service.searchItems(txtQuery.text.trim());
                  }),
                  child: const Text('Buscar'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<Item>>(
                future: _futureItems,
                builder: (context, snap) {
                  if (_futureItems == null) return const Center(child: Text('Realice una búsqueda'));
                  if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                  final items = snap.data!;
                  return ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, i) => _buildItem(items[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

#### `lib/views/SavedView.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class SavedView extends StatefulWidget {
  const SavedView({super.key});

  @override
  State<SavedView> createState() => _SavedViewState();
}

class _SavedViewState extends State<SavedView> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListItems();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteItem(id);
    await _syncTotal();
  }

  void _editar(ItemTableData item) {
    final txtName = TextEditingController(text: item.name);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar'),
        content: TextField(controller: txtName),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              await db.updateItem(item.id, ItemTableCompanion(name: dr.Value(txtName.text)));
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(ItemTableData item) {
    return Card(
      child: Row(
        children: [
          Image.network(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(item.description),
              ],
            ),
          ),
          IconButton(icon: const Icon(Icons.edit), onPressed: () => _editar(item)),
          IconButton(icon: const Icon(Icons.delete), onPressed: () => _eliminar(item.id)),
        ],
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
      appBar: AppBar(title: const Text('Saved')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<ItemTableData>>(
              future: db.getListItems(),
              builder: (context, snap) {
                if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                final list = snap.data!;
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) => _buildCard(list[i]),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('Total registrados: $total', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
```

### 2.2 Con BLoC (Lista de Objetos)

El cambio clave respecto a 1.2 es que `ItemLoaded` guarda **`List<Item>`** y el `BlocBuilder` devuelve un `ListView.builder`.

#### `lib/bloc/item_event.dart`
```dart
abstract class ItemEvent {}
class SearchItemEvent extends ItemEvent {
  final String query;
  SearchItemEvent(this.query);
}
```

#### `lib/bloc/item_state.dart`
```dart
import '../api/Item.dart';

abstract class ItemState {}
class ItemInitial extends ItemState {}
class ItemLoading extends ItemState {}
class ItemLoaded extends ItemState {
  final List<Item> items;
  ItemLoaded(this.items);
}
class ItemError extends ItemState {
  final String mensaje;
  ItemError(this.mensaje);
}
```

#### `lib/bloc/item_bloc.dart`
```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/Service.dart';
import 'item_event.dart';
import 'item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  ItemBloc() : super(ItemInitial()) {
    on<SearchItemEvent>((event, emit) async {
      emit(ItemLoading());
      try {
        final items = await Service.searchItems(event.query);
        emit(ItemLoaded(items));
      } catch (e) {
        emit(ItemError(e.toString()));
      }
    });
  }
}
```

#### `lib/main.dart` (Con BLoC)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/item_bloc.dart';
import 'views/HomeView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BlocProvider ---
    return BlocProvider(
      create: (_) => ItemBloc(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeView(),
      ),
    );
    // --- Aquí termina el BlocProvider ---
  }
}
```

#### `lib/views/SearchView.dart` (Con BLoC)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Item.dart';
import '../bloc/item_bloc.dart';
import '../bloc/item_event.dart';
import '../bloc/item_state.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final txtQuery = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _guardar(Item item) async {
    await db.insertItem(ItemTableCompanion(
      id: dr.Value(item.id),
      name: dr.Value(item.name),
      description: dr.Value(item.description),
      imageUrl: dr.Value(item.imageUrl),
    ));
    final lista = await db.getListItems();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Guardado')));
  }

  Widget _buildItem(Item item) {
    return Card(
      child: ListTile(
        leading: Image.network(item.imageUrl, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(item.name),
        subtitle: Text(item.description),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: () => _guardar(item),
        ),
      ),
    );
  }

  @override
  void dispose() {
    txtQuery.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search BLoC')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: TextField(controller: txtQuery, decoration: const InputDecoration(hintText: 'Buscar'))),
                // --- Aquí empieza el disparo de evento BLoC ---
                ElevatedButton(
                  onPressed: () => context.read<ItemBloc>().add(SearchItemEvent(txtQuery.text.trim())),
                  child: const Text('Buscar'),
                ),
                // --- Aquí termina el disparo de evento BLoC ---
              ],
            ),
            const SizedBox(height: 12),
            // --- Aquí empieza el BlocBuilder ---
            Expanded(
              child: BlocBuilder<ItemBloc, ItemState>(
                builder: (context, state) {
                  if (state is ItemLoading) return const Center(child: CircularProgressIndicator());
                  if (state is ItemError) return Center(child: Text(state.mensaje));
                  if (state is ItemLoaded) {
                    return ListView.builder(
                      itemCount: state.items.length,
                      itemBuilder: (_, i) => _buildItem(state.items[i]),
                    );
                  }
                  return const Center(child: Text('Realice una búsqueda'));
                },
              ),
            ),
            // --- Aquí termina el BlocBuilder ---
          ],
        ),
      ),
    );
  }
}
```

---

## Caso 3: API Objeto con Arreglo Simple

**JSON ejemplo:**
```json
{ "id": 1, "name": "Hola", "actors": ["Alex", "Fernando", "Joel"] }
```

**Truco de examen:** En el modelo se parsea con `List<String>.from(json['actors'] ?? [])` y en Drift se guarda como un solo `TextColumn` usando `movie.actors.join(', ')` (sin crear tablas extra).

### 3.1 Sin BLoC (Objeto con Arreglo)

#### `lib/api/Movie.dart`
```dart
class Movie {
  final int id;
  final String name;
  final List<String> actors;

  Movie({required this.id, required this.name, required this.actors});

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      actors: List<String>.from(json['actors'] ?? []),
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Movie.dart';

class Service {
  static String URL_BASE = "https://tu-api.com/movies";

  static Future<Movie> queryMovie(String id) async {
    final response = await http.get(Uri.parse("$URL_BASE/$id"));
    if (response.statusCode == 200) {
      return Movie.fromJson(json.decode(response.body));
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class MovieTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text().named('name')();
  TextColumn get actors => text().named('actors')(); // Guardado como "Alex, Fernando, Joel"
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbMovie.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [MovieTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertMovie(MovieTableCompanion data) => into(movieTable).insert(data);
  Future<List<MovieTableData>> getListMovies() => select(movieTable).get();
  Future<int> updateMovie(int id, MovieTableCompanion data) =>
      (update(movieTable)..where((t) => t.id.equals(id))).write(data);
  Future<int> deleteMovie(int id) =>
      (delete(movieTable)..where((t) => t.id.equals(id))).go();
}
```

#### 3.1.1 — 2 Pantallas (Caso 3)
##### `lib/main.dart` (2 pantallas + BottomBar opcional)
```dart
import 'package:flutter/material.dart';
import 'views/QueryMovie.dart';
import 'views/ListMovie.dart';
import 'views/HomeView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QueryMovie(), // Usar MainTabs() para BottomBar o HomeView() para 3 pantallas
    );
  }
}

// --- Aquí empieza el BottomNavigationBar (2 pantallas) ---
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [QueryMovie(), ListMovie()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
  }
}
// --- Aquí termina el BottomNavigationBar (2 pantallas) ---
```

#### 3.1.2 — 3 Pantallas con Home (Caso 3)
En `main.dart`, usa `home: const HomeView()`.

##### `lib/views/HomeView.dart` (3 pantallas)
```dart
import 'package:flutter/material.dart';
import 'QueryMovie.dart';
import 'ListMovie.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // --- Aquí empieza el estado del BottomNavigationBar ---
  int _index = 0;
  // --- Aquí termina el estado del BottomNavigationBar ---

  Widget _homeBody() {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://picsum.photos/300/180', height: 180),
            const SizedBox(height: 20),
            // --- Aquí empieza la navegación con botones ---
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QueryMovie())),
              child: const Text('Consultar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListMovie())),
              child: const Text('Guardados'),
            ),
            // --- Aquí termina la navegación con botones ---
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BottomNavigationBar (3 pantallas) ---
    final pantallas = [_homeBody(), const QueryMovie(), const ListMovie()];
    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
    // --- Aquí termina el BottomNavigationBar (3 pantallas) ---
  }
}
```

#### `lib/views/QueryMovie.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/Movie.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';
import 'ListMovie.dart';

class QueryMovie extends StatefulWidget {
  const QueryMovie({super.key});

  @override
  State<QueryMovie> createState() => _QueryMovieState();
}

class _QueryMovieState extends State<QueryMovie> {
  final txtId = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  late Future<Movie> _futureMovie;
  int total = 0;

  @override
  void initState() {
    super.initState();
    _futureMovie = Service.queryMovie('1');
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _guardar(Movie movie) async {
    await db.insertMovie(MovieTableCompanion(
      id: dr.Value(movie.id),
      name: dr.Value(movie.name),
      actors: dr.Value(movie.actors.join(', ')),
    ));
    final lista = await db.getListMovies();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListMovie()));
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Película (Total: $total)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<Movie>(
          future: _futureMovie,
          builder: (context, snap) {
            if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final movie = snap.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: txtId, decoration: const InputDecoration(hintText: 'Ingrese Id')),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => setState(() {
                    _futureMovie = Service.queryMovie(txtId.text);
                  }),
                  child: const Text('Consultar'),
                ),
                const SizedBox(height: 16),
                Text('Nombre: ${movie.name}', style: const TextStyle(fontWeight: FontWeight.bold)),
                const Text('Actores:'),
                // --- Mostrar arreglo simple ---
                ...movie.actors.map((actor) => Text('- $actor')),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () => _guardar(movie), child: const Text('Grabar')),
                TextButton(
                  onPressed: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListMovie()));
                    _cargarTotal();
                  },
                  child: const Text('Ver Guardados'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
```

#### `lib/views/ListMovie.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class ListMovie extends StatefulWidget {
  const ListMovie({super.key});

  @override
  State<ListMovie> createState() => _ListMovieState();
}

class _ListMovieState extends State<ListMovie> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListMovies();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteMovie(id);
    await _syncTotal();
  }

  void _editar(MovieTableData item) {
    final txtActors = TextEditingController(text: item.actors);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar Actores'),
        content: TextField(controller: txtActors),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              await db.updateMovie(item.id, MovieTableCompanion(actors: dr.Value(txtActors.text)));
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Guardar'),
          ),
        ],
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
      appBar: AppBar(title: Text('Películas (Total: $total)')),
      body: FutureBuilder<List<MovieTableData>>(
        future: db.getListMovies(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final item = list[i];
              return ListTile(
                leading: Text('${item.id}'),
                title: Text(item.name),
                subtitle: Text('Actores: ${item.actors}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _editar(item)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => _eliminar(item.id)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```

### 3.2 Con BLoC (Objeto con Arreglo)

El patrón BLoC es idéntico al **1.2**, solo cambia `Post` → `Movie` y en el `BlocBuilder` se renderizan los actores con `...movie.actors.map((a) => Text('- $a'))`.

---

## Caso 4 (Sorpresa): API Objeto dentro de Objeto

**JSON ejemplo (tipo JSONPlaceholder `/users/1`):**
```json
{
  "id": 1,
  "name": "Leanne Graham",
  "email": "Sincere@april.biz",
  "address": {
    "street": "Kulas Light",
    "city": "Gwenborough"
  }
}
```

**Truco de examen:** Crea la clase interna `Address.fromJson(json['address'] ?? {})` en el modelo, y en Drift **aplana** los campos (`street`, `city`) como columnas normales en una sola tabla.

### 4.1 Sin BLoC (Objeto Anidado)

#### `lib/api/User.dart`
```dart
class Address {
  final String street;
  final String city;

  Address({required this.street, required this.city});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] ?? '',
      city: json['city'] ?? '',
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final Address address;

  User({required this.id, required this.name, required this.email, required this.address});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      address: Address.fromJson(json['address'] ?? {}),
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'User.dart';

class Service {
  static String URL_BASE = "https://jsonplaceholder.typicode.com/users";

  static Future<User> queryUser(String id) async {
    final response = await http.get(Uri.parse("$URL_BASE/$id"));
    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class UserTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text().named('name')();
  TextColumn get email => text().named('email')();
  TextColumn get street => text().named('street')();
  TextColumn get city => text().named('city')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbUser.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [UserTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<int> insertUser(UserTableCompanion data) => into(userTable).insert(data);
  Future<List<UserTableData>> getListUsers() => select(userTable).get();
  Future<int> updateUser(int id, UserTableCompanion data) =>
      (update(userTable)..where((t) => t.id.equals(id))).write(data);
  Future<int> deleteUser(int id) =>
      (delete(userTable)..where((t) => t.id.equals(id))).go();
}
```

#### 4.1.1 — 2 Pantallas (Caso 4)
##### `lib/main.dart` (2 pantallas + BottomBar opcional)
```dart
import 'package:flutter/material.dart';
import 'views/QueryUser.dart';
import 'views/ListUser.dart';
import 'views/HomeView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QueryUser(), // Usar MainTabs() para BottomBar o HomeView() para 3 pantallas
    );
  }
}

// --- Aquí empieza el BottomNavigationBar (2 pantallas) ---
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [QueryUser(), ListUser()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
  }
}
// --- Aquí termina el BottomNavigationBar (2 pantallas) ---
```

#### 4.1.2 — 3 Pantallas con Home (Caso 4)
En `main.dart`, usa `home: const HomeView()`.

##### `lib/views/HomeView.dart` (3 pantallas)
```dart
import 'package:flutter/material.dart';
import 'QueryUser.dart';
import 'ListUser.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // --- Aquí empieza el estado del BottomNavigationBar ---
  int _index = 0;
  // --- Aquí termina el estado del BottomNavigationBar ---

  Widget _homeBody() {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://picsum.photos/300/180', height: 180),
            const SizedBox(height: 20),
            // --- Aquí empieza la navegación con botones ---
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QueryUser())),
              child: const Text('Consultar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListUser())),
              child: const Text('Guardados'),
            ),
            // --- Aquí termina la navegación con botones ---
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BottomNavigationBar (3 pantallas) ---
    final pantallas = [_homeBody(), const QueryUser(), const ListUser()];
    return Scaffold(
      body: pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Consulta'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Guardados'),
        ],
      ),
    );
    // --- Aquí termina el BottomNavigationBar (3 pantallas) ---
  }
}
```

#### `lib/views/QueryUser.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/User.dart';
import '../api/Service.dart';
import '../database/database.dart';
import '../pref/preferences.dart';
import 'ListUser.dart';

class QueryUser extends StatefulWidget {
  const QueryUser({super.key});

  @override
  State<QueryUser> createState() => _QueryUserState();
}

class _QueryUserState extends State<QueryUser> {
  final txtId = TextEditingController();
  final db = AppDatabase(NativeDatabase.memory());
  late Future<User> _futureUser;
  int total = 0;

  @override
  void initState() {
    super.initState();
    _futureUser = Service.queryUser('1');
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _guardar(User user) async {
    await db.insertUser(UserTableCompanion(
      id: dr.Value(user.id),
      name: dr.Value(user.name),
      email: dr.Value(user.email),
      street: dr.Value(user.address.street),
      city: dr.Value(user.address.city),
    ));
    final lista = await db.getListUsers();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListUser()));
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Usuario (Total: $total)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<User>(
          future: _futureUser,
          builder: (context, snap) {
            if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final user = snap.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: txtId, decoration: const InputDecoration(hintText: 'Ingrese Id (1-10)')),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => setState(() {
                    _futureUser = Service.queryUser(txtId.text);
                  }),
                  child: const Text('Consultar'),
                ),
                const SizedBox(height: 16),
                Text('Nombre: ${user.name}'),
                Text('Email: ${user.email}'),
                Text('Calle: ${user.address.street}'),
                Text('Ciudad: ${user.address.city}'),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () => _guardar(user), child: const Text('Grabar')),
                TextButton(
                  onPressed: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => const ListUser()));
                    _cargarTotal();
                  },
                  child: const Text('Ver Guardados'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
```

#### `lib/views/ListUser.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class ListUser extends StatefulWidget {
  const ListUser({super.key});

  @override
  State<ListUser> createState() => _ListUserState();
}

class _ListUserState extends State<ListUser> {
  final db = AppDatabase(NativeDatabase.memory());
  int total = 0;

  @override
  void initState() {
    super.initState();
    _syncTotal();
  }

  Future<void> _syncTotal() async {
    final lista = await db.getListUsers();
    await Preferences.saveTotalItems(lista.length);
    total = await Preferences.getTotalItems();
    if (mounted) setState(() {});
  }

  Future<void> _eliminar(int id) async {
    await db.deleteUser(id);
    await _syncTotal();
  }

  void _editar(UserTableData item) {
    final txtCity = TextEditingController(text: item.city);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar Ciudad'),
        content: TextField(controller: txtCity),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              await db.updateUser(item.id, UserTableCompanion(city: dr.Value(txtCity.text)));
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Guardar'),
          ),
        ],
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
      appBar: AppBar(title: Text('Usuarios (Total: $total)')),
      body: FutureBuilder<List<UserTableData>>(
        future: db.getListUsers(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final item = list[i];
              return ListTile(
                leading: Text('${item.id}'),
                title: Text(item.name),
                subtitle: Text('${item.email}\n${item.street} - ${item.city}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _editar(item)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => _eliminar(item.id)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```

### 4.2 Con BLoC (Objeto Anidado)

El patrón BLoC es idéntico al **1.2**, solo cambia `Post` → `User` y en el `BlocBuilder` se accede a `user.address.street` y `user.address.city`.

---

## Caso 5: Catálogo + Detalle + Carrito — API Objetos Planos

**Flujo NetStore (sin buscador):** Carga directa de catálogo desde API → al tocar un producto abre `DetailView` → botón **Agregar al carrito** (incrementa `quantity` si ya existe) → pestaña **Carrito** muestra imagen, nombre, precio, cantidad, eliminar y **Total a pagar** al final.

**JSON ejemplo (lista directa de objetos planos):**
```json
[
  { "id": 1, "title": "Mochila", "price": 109.95, "description": "Detalle...", "category": "ropa", "image": "https://..." }
]
```

### 5.1 Sin BLoC (Catálogo Plano)

#### `lib/api/Product.dart`
```dart
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://fakestoreapi.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(URL_BASE));
    if (response.statusCode == 200) {
      final List list = json.decode(response.body);
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart` (Con incremento de cantidad si ya existe)
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CartTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get title => text().named('title')();
  RealColumn get price => real().named('price')();
  TextColumn get image => text().named('image')();
  IntColumn get quantity => integer().named('quantity')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbCart.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [CartTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<List<CartTableData>> getCart() => select(cartTable).get();

  Future<void> addOrIncrement(CartTableCompanion item, int id) async {
    final existing = await (select(cartTable)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing != null) {
      await (update(cartTable)..where((t) => t.id.equals(id)))
          .write(CartTableCompanion(quantity: Value(existing.quantity + 1)));
    } else {
      await into(cartTable).insert(item);
    }
  }

  Future<int> deleteFromCart(int id) =>
      (delete(cartTable)..where((t) => t.id.equals(id))).go();
}
```

#### 5.1.1 — 2 Pestañas + Detalle (Caso 5)
##### `lib/main.dart`
```dart
import 'package:flutter/material.dart';
import 'views/CatalogView.dart';
import 'views/CartView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainTabs(),
    );
  }
}

// --- Aquí empieza el BottomNavigationBar (2 pestañas: Productos / Carrito) ---
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [CatalogView(), CartView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Productos'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
        ],
      ),
    );
  }
}
// --- Aquí termina el BottomNavigationBar ---
```

#### 5.1.2 — Con Home (Caso 5)
En `main.dart`, cambia `home: const MainTabs()` por `home: const HomeView()`.

##### `lib/views/HomeView.dart`
```dart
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
      appBar: AppBar(title: const Text('NetStore')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('https://picsum.photos/300/180', height: 180),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CatalogView())),
              child: const Text('Productos'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartView())),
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
```

#### `lib/views/CatalogView.dart`
```dart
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
      appBar: AppBar(title: const Text('Productos')),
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
```

#### `lib/views/DetailView.dart`
```dart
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
      appBar: AppBar(title: const Text('Detalle')),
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
```

#### `lib/views/CartView.dart`
```dart
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import '../database/database.dart';
import '../pref/preferences.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final db = AppDatabase(NativeDatabase.memory());

  Future<void> _eliminar(int id) async {
    await db.deleteFromCart(id);
    final cart = await db.getCart();
    await Preferences.saveTotalItems(cart.length);
    if (mounted) setState(() {});
  }

  Widget _buildCartItem(CartTableData item) {
    return Card(
      child: ListTile(
        leading: Image.network(item.image, width: 55, height: 55, fit: BoxFit.cover),
        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('\$${item.price.toStringAsFixed(2)}  |  Cant: ${item.quantity}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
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
      appBar: AppBar(title: const Text('Carrito')),
      body: FutureBuilder<List<CartTableData>>(
        future: db.getCart(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          final totalPagar = list.fold<double>(0.0, (sum, e) => sum + (e.price * e.quantity));
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) => _buildCartItem(list[i]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Total a pagar: \$${totalPagar.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
```

### 5.2 Con BLoC (Catálogo Plano)

#### `lib/bloc/product_event.dart`
```dart
abstract class ProductEvent {}
class LoadProductsEvent extends ProductEvent {}
```

#### `lib/bloc/product_state.dart`
```dart
import '../api/Product.dart';

abstract class ProductState {}
class ProductInitial extends ProductState {}
class ProductLoading extends ProductState {}
class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded(this.products);
}
class ProductError extends ProductState {
  final String mensaje;
  ProductError(this.mensaje);
}
```

#### `lib/bloc/product_bloc.dart`
```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/Service.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<LoadProductsEvent>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await Service.getProducts();
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}
```

#### `lib/main.dart` (Con BLoC — 5.2.1 `MainTabs()` / 5.2.2 `HomeView()`)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/product_bloc.dart';
import 'bloc/product_event.dart';
import 'views/CatalogView.dart';
import 'views/CartView.dart';
import 'views/HomeView.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Aquí empieza el BlocProvider ---
    return BlocProvider(
      create: (_) => ProductBloc()..add(LoadProductsEvent()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainTabs(), // Cambiar a HomeView() para 5.2.2 (con Home)
      ),
    );
    // --- Aquí termina el BlocProvider ---
  }
}

class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pantallas = const [CatalogView(), CartView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pantallas[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Productos'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
        ],
      ),
    );
  }
}
```

#### `lib/views/CatalogView.dart` (Con BLoC)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/Product.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_state.dart';
import 'DetailView.dart';

class CatalogView extends StatelessWidget {
  const CatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Productos BLoC')),
      // --- Aquí empieza el BlocBuilder ---
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) return const Center(child: CircularProgressIndicator());
          if (state is ProductError) return Center(child: Text(state.mensaje));
          if (state is ProductLoaded) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (_, i) {
                final Product p = state.products[i];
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
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
      // --- Aquí termina el BlocBuilder ---
    );
  }
}
```

---

## Caso 6: Catálogo + Detalle + Carrito — API Lista Envuelta

**JSON ejemplo (tipo `https://dummyjson.com/products`):**
```json
{
  "products": [
    { "id": 1, "title": "Essence Mascara", "price": 9.99, "description": "...", "category": "beauty", "thumbnail": "https://..." }
  ]
}
```

### 6.1 Sin BLoC (Lista Envuelta)

#### `lib/api/Product.dart`
```dart
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['thumbnail'] ?? '',
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://dummyjson.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(URL_BASE));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded['products'] ?? [];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception("Error en conexion");
  }
}
```

#### 6.1.1 — 2 Pestañas + Detalle (Caso 6)
`lib/database/database.dart`, `lib/main.dart`, `lib/views/CatalogView.dart`, `lib/views/DetailView.dart` y `lib/views/CartView.dart` son **idénticos al Caso 5.1.1**.

#### 6.1.2 — Con Home (Caso 6)
`lib/views/HomeView.dart` es **idéntico al Caso 5.1.2** (y `home: const HomeView()` en `main.dart`).

### 6.2 Con BLoC (Lista Envuelta)
Los 3 archivos de `lib/bloc/`, `main.dart` (`6.2.1` con `MainTabs()` / `6.2.2` con `HomeView()`) y `CatalogView.dart` son **idénticos al Caso 5.2**.

---

## Caso 7: Catálogo + Detalle + Carrito — API con Arreglo Simple

**JSON ejemplo (`https://dummyjson.com/products` con `tags: [...]`):**
```json
{
  "products": [
    {
      "id": 1,
      "title": "Essence Mascara",
      "price": 9.99,
      "description": "...",
      "category": "beauty",
      "thumbnail": "https://...",
      "tags": ["beauty", "mascara"]
    }
  ]
}
```

### 7.1 Sin BLoC (Catálogo con Arreglo)

#### `lib/api/Product.dart`
```dart
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final List<String> tags;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.tags,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['thumbnail'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://dummyjson.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(URL_BASE));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List list = decoded['products'] ?? [];
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CartTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get title => text().named('title')();
  RealColumn get price => real().named('price')();
  TextColumn get image => text().named('image')();
  TextColumn get tags => text().named('tags')(); // Guardado como "beauty, mascara"
  IntColumn get quantity => integer().named('quantity')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbCartTags.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [CartTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<List<CartTableData>> getCart() => select(cartTable).get();

  Future<void> addOrIncrement(CartTableCompanion item, int id) async {
    final existing = await (select(cartTable)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing != null) {
      await (update(cartTable)..where((t) => t.id.equals(id)))
          .write(CartTableCompanion(quantity: Value(existing.quantity + 1)));
    } else {
      await into(cartTable).insert(item);
    }
  }

  Future<int> deleteFromCart(int id) =>
      (delete(cartTable)..where((t) => t.id.equals(id))).go();
}
```

#### 7.1.1 — 2 Pestañas + Detalle (Caso 7)
`lib/main.dart`, `lib/views/CatalogView.dart` y `lib/views/CartView.dart` son **idénticos al Caso 5.1.1**.

##### `lib/views/DetailView.dart` (Con arreglo `tags`)
```dart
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
      appBar: AppBar(title: const Text('Detalle')),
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
```

#### 7.1.2 — Con Home (Caso 7)
`lib/views/HomeView.dart` es **idéntico al Caso 5.1.2** (y `home: const HomeView()` en `main.dart`).

### 7.2 Con BLoC (Catálogo con Arreglo)
Los 3 archivos de `lib/bloc/`, `main.dart` (`7.2.1` con `MainTabs()` / `7.2.2` con `HomeView()`) y `CatalogView.dart` son **idénticos al Caso 5.2**.

---

## Caso 8 (NetStore / Sorpresa): Catálogo + Detalle + Carrito — API Objeto Anidado

**Caso real del examen `NetStore` (`https://fakestoreapi.com/products`):**
```json
[
  {
    "id": 1,
    "title": "Fjallraven Backpack",
    "price": 109.95,
    "description": "Your perfect pack...",
    "category": "men's clothing",
    "image": "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png",
    "rating": { "rate": 3.9, "count": 120 }
  }
]
```

### 8.1 Sin BLoC (NetStore)

#### `lib/api/Product.dart`
```dart
class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: int.tryParse(json['count'].toString()) ?? 0,
    );
  }
}

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: Rating.fromJson(json['rating'] ?? {}),
    );
  }
}
```

#### `lib/api/Service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Product.dart';

class Service {
  static String URL_BASE = "https://fakestoreapi.com/products";

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(URL_BASE));
    if (response.statusCode == 200) {
      final List list = json.decode(response.body);
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception("Error en conexion");
  }
}
```

#### `lib/database/database.dart`
```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CartTable extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get title => text().named('title')();
  RealColumn get price => real().named('price')();
  TextColumn get image => text().named('image')();
  RealColumn get rate => real().named('rate')();
  IntColumn get quantity => integer().named('quantity')();
}

LazyDatabase abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'dbNetStore.db.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [CartTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase(NativeDatabase nativeDatabase) : super(abrirConexion());

  @override
  int get schemaVersion => 1;

  Future<List<CartTableData>> getCart() => select(cartTable).get();

  Future<void> addOrIncrement(CartTableCompanion item, int id) async {
    final existing = await (select(cartTable)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing != null) {
      await (update(cartTable)..where((t) => t.id.equals(id)))
          .write(CartTableCompanion(quantity: Value(existing.quantity + 1)));
    } else {
      await into(cartTable).insert(item);
    }
  }

  Future<int> deleteFromCart(int id) =>
      (delete(cartTable)..where((t) => t.id.equals(id))).go();
}
```

#### 8.1.1 — 2 Pestañas + Detalle (Caso 8)
`lib/main.dart`, `lib/views/CatalogView.dart` y `lib/views/CartView.dart` son **idénticos al Caso 5.1.1**.

##### `lib/views/DetailView.dart` (Con `rating.rate` y `rating.count`)
```dart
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
        rate: dr.Value(p.rating.rate),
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
      appBar: AppBar(title: const Text('Detalle Producto')),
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
            Text('Rating: ${p.rating.rate} (${p.rating.count} votos)'),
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
```

#### 8.1.2 — Con Home (Caso 8)
`lib/views/HomeView.dart` es **idéntico al Caso 5.1.2** (y `home: const HomeView()` en `main.dart`).

### 8.2 Con BLoC (NetStore)
Los 3 archivos de `lib/bloc/`, `main.dart` (`8.2.1` con `MainTabs()` / `8.2.2` con `HomeView()`) y `CatalogView.dart` son **idénticos al Caso 5.2**.

---

## Opcionales / Notas de Estudio

- Ver enunciados de práctica con sus JSON en [ENUNCIADOS_PRACTICA.md](ENUNCIADOS_PRACTICA.md).
- **Error típico de tipos con `TextEditingController`:** nunca hagas `txtId as String` (da `type 'TextEditingController' is not a subtype of type 'String'`). Para leer el texto siempre usa `txtId.text`, y si tu `Service` recibe un `int`, convierte de forma segura con:
  ```dart
  int.tryParse(txtId.text.trim()) ?? 1
  ```
- **Error típico con `setState`:** nunca uses flecha `=>` al asignar un `Future` dentro de `setState` (`setState(() => _future = ...)` falla); usa siempre llaves: `setState(() { _future = ...; })`.
- **Error típico en Flutter 3.50:** no mezcles `package:material_ui/material_ui.dart` en `main.dart` con `package:flutter/material.dart` en las vistas (causa `No MaterialLocalizations found`). Usa `package:flutter/material.dart` en todos los archivos.
- **Error típico con `double` en JSON (`price`, `rate`):** si la API devuelve un entero (`10` o `3`), asignarlo directo a `double` crashea (`type 'int' is not a subtype of type 'double'`). Usa siempre:
  ```dart
  (json['price'] as num?)?.toDouble() ?? 0.0
  ```
- **Error típico de `CircularProgressIndicator` infinito:** pon siempre `if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));` **antes** de `if (!snap.hasData)` en tus `FutureBuilder`, y no olvides `super.initState();` dentro de `initState()`.
- **Error típico de sintaxis en clases:** las declaraciones `class` en Dart NO llevan paréntesis (`class MainTabs extends StatefulWidget`, nunca `class MainTabs()`).
- Si el proyecto está en `D:` y la caché de Pub en `C:`, agrega `kotlin.incremental=false` en `android/gradle.properties`.

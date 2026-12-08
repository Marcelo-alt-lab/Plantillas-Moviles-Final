import 'package:material_ui/material_ui.dart';
import 'package:plantilla/views/ListPost.dart';
import '../api/Post.dart';
import '../api/Service.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../database/database.dart';
import '../pref/preferences.dart';

class QueryPost extends StatefulWidget {
  const QueryPost({super.key});

  @override
  State<QueryPost> createState() => _QueryPostState();
}

class _QueryPostState extends State<QueryPost> {
  final TextEditingController txtId = TextEditingController();
  final AppDatabase database = AppDatabase(NativeDatabase.memory());
  late Future<Post> _futurePost;
  int totalItems = 0;

  @override
  void initState() {
    super.initState();
    _futurePost = Service.queryPostOne();
    _cargarTotal();
  }

  Future<void> _cargarTotal() async {
    final total = await Preferences.getTotalItems();
    setState(() {
      totalItems = total;
    });
  }

  Future<void> _guardarPost(Post post) async {
    await database.insertPost(
      PosteoCompanion(
        id: dr.Value(post.id),
        userId: dr.Value(post.userId),
        title: dr.Value(post.title),
        body: dr.Value(post.body),
      ),
    );
    final lista = await database.getListPost();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ListPost()),
    );
    _cargarTotal();
  }

  @override
  void dispose() {
    txtId.dispose();
    database.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Consulta Post (Total: $totalItems)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: FutureBuilder<Post>(
            future: _futurePost,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                final post = snapshot.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: txtId,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        hintText: 'Ingrese Id',
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _futurePost = Service.queryPost(txtId.text);
                        });
                      },
                      child: const Text('Realizar Consulta'),
                    ),
                    const SizedBox(height: 16),
                    Text('ID: ${post.id}'),
                    Text('UserId: ${post.userId}'),
                    Text('Title: ${post.title}'),
                    Text('Body: ${post.body}'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => _guardarPost(post),
                      child: const Text('Grabar Post'),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ListPost(),
                          ),
                        );
                        _cargarTotal();
                      },
                      child: const Text('Ver Guardados'),
                    ),
                  ],
                );
              } else if (snapshot.hasError) {
                return Text('${snapshot.error}');
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ),
      ),
    );
  }
}

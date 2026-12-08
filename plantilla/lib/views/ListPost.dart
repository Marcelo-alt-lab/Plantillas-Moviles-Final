import 'package:material_ui/material_ui.dart';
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
  final AppDatabase database = AppDatabase(NativeDatabase.memory());
  int totalItems = 0;

  @override
  void initState() {
    super.initState();
    _sincronizarTotal();
  }

  Future<void> _sincronizarTotal() async {
    final lista = await database.getListPost();
    await Preferences.saveTotalItems(lista.length);
    final total = await Preferences.getTotalItems();
    if (!mounted) return;
    setState(() {
      totalItems = total;
    });
  }

  Future<void> _eliminarPost(int id) async {
    await database.deletePost(id);
    await _sincronizarTotal();
  }

  void _mostrarDialogoEditar(PosteoData postData) {
    final txtTitle = TextEditingController(text: postData.title);
    final txtBody = TextEditingController(text: postData.body);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Editar Post #${postData.id}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: txtTitle,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: txtBody,
              decoration: const InputDecoration(labelText: 'Body'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              await database.updatePost(
                postData.id,
                PosteoCompanion(
                  title: dr.Value(txtTitle.text),
                  body: dr.Value(txtBody.text),
                ),
              );
              if (!context.mounted) return;
              Navigator.pop(context);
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
    database.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista Posts (Total: $totalItems)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<PosteoData>>(
        future: database.getListPost(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final postList = snapshot.data!;
            if (postList.isEmpty) {
              return const Center(child: Text('No hay registros guardados'));
            }
            return ListView.builder(
              itemCount: postList.length,
              itemBuilder: (context, index) {
                final postData = postList[index];
                return ListTile(
                  leading: Text(postData.id.toString()),
                  title: Text(postData.title),
                  subtitle: Text(postData.body),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _mostrarDialogoEditar(postData),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _eliminarPost(postData.id),
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

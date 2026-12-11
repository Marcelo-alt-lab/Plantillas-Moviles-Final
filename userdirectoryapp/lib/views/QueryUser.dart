import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' as dr;
import '../api/User.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';
import '../bloc/user_state.dart';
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

  Future<void> _guardar(User user) async {
    await db.insertUser(
      UserTableCompanion(
        id: dr.Value(user.id),
        name: dr.Value(user.name),
        email: dr.Value(user.email),
        street: dr.Value(user.address.street),
        city: dr.Value(user.address.city),
        companyName: dr.Value(user.company.name),
      ),
    );
    final lista = await db.getListUsers();
    await Preferences.saveTotalItems(lista.length);
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ListUser()),
    );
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
      appBar: AppBar(
        title: Text('Usuario BLoC (Total: $total)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: txtId,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Ingrese Id (1-10)',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  final id = txtId.text.trim().isEmpty ? '1' : txtId.text.trim();
                  context.read<UserBloc>().add(BuscarUserEvent(id));
                },
                child: const Text('Consultar'),
              ),
              const SizedBox(height: 16),
              BlocBuilder<UserBloc, UserState>(
                builder: (context, state) {
                  if (state is UserLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is UserError) {
                    return Text('Error: ${state.mensaje}');
                  }
                  if (state is UserLoaded) {
                    final user = state.user;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ID: ${user.id}'),
                        Text('Nombre: ${user.name}'),
                        Text('Email: ${user.email}'),
                        Text('Calle: ${user.address.street}'),
                        Text('Ciudad: ${user.address.city}'),
                        Text('Empresa: ${user.company.name}'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => _guardar(user),
                          child: const Text('Grabar'),
                        ),
                      ],
                    );
                  }
                  return const Text('Ingrese un ID para consultar');
                },
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ListUser()),
                  );
                  _cargarTotal();
                },
                child: const Text('Ver Guardados'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

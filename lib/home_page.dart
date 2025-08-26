import 'package:flutter/material.dart';
import 'app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bem vindo Flutter')),
      body: const Center(child: Text('Aqui vc vai aprender sobre flutter!')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.listagemDeMaquina);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

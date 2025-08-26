import 'package:flutter/material.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();

  String nome = '';
  String email = '';
  String senha = '';

  void _mostrarDados() {
    print("Dados encontrados");
    print('Nome: $nome');
    print('Email: $email');
    print('Senha $senha');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de usuário')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nome'),
                onSaved: (newValue) => nome = newValue ?? '',
                validator: (value) => value!.isEmpty ? "Digite seu nome" : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                onSaved: (newValue) => email = newValue ?? '',
                validator: (value) =>
                    value!.contains("@") ? null : "Digite seu email",
              ),
              const SizedBox(height: 16),

              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Senha'),
                onSaved: (newValue) => senha = newValue ?? '',
                validator: (value) =>
                    value!.length < 6 ? "Minimo de 6 caracteres" : null,
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                  }
                  _mostrarDados();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                child: const Text('Cadastrar', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

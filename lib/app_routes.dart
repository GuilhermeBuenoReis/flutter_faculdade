import 'package:aula_forms/cadastro_page.dart';
import 'package:aula_forms/detalhe_maquina.dart';
import 'package:aula_forms/listagem_de_maquina.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'details_page.dart';

class AppRoutes {
  static const home = '/';
  static const detalhes = '/detalhes';
  static const cadastro = '/cadastro';
  static const detalheMaquina = '/detalheaquina';
  static const listagemDeMaquina = '/listagemmaquinas';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => HomePage(),
    detalhes: (context) => DetailsPage(),
    cadastro: (context) => CadastroPage(),
    detalheMaquina: (context) => DetalheMaquina(),
    listagemDeMaquina: (context) => ListagemDeMaquina(),
  };
}

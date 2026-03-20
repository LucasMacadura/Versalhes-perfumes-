import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:versalhes/models/marca.dart';
import 'package:versalhes/models/tipo.dart';

import 'package:versalhes/widgets/home.dart';

class AppState with ChangeNotifier {
  String token = "";

  List<Marca> marcas = [];
  List<int> filtroMarcas = [];

  List<Tipo> tipos = [];
  List<int> filtroTipos = [];

  String ordenacao = "MaisRelevantes";

  void atualizarListeners() {
    notifyListeners();
  }

  void gravarToken(String valor) {
    token = valor;
    notifyListeners();
  }

  void gravarOpcoesFiltro(List<Marca> listaMarcas, List<Tipo> listaTipos) {
    marcas = listaMarcas;
    tipos = listaTipos;
  }

  void gravarFiltrosSelecionados(
    List<int> marcasSelecionadas,
    List<int> tiposSelecionados,
  ) {
    filtroMarcas = marcasSelecionadas;
    filtroTipos = tiposSelecionados;
    notifyListeners();
  }

  void gravarOrdenacao(String valor) {
    ordenacao = valor;
    notifyListeners();
  }
}

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

void main() => runApp(
  ChangeNotifierProvider(create: (_) => AppState(), child: const MyApp()),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [routeObserver],
      title: 'Versalhes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 19, 136, 243),
        ),
      ),
      home: const Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}

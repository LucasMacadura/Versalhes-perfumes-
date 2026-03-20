import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:versalhes/models/marca.dart';
import 'package:versalhes/models/tipo.dart';
import 'package:versalhes/models/perfume.dart';
import 'package:versalhes/services/api_exception.dart';

import 'package:versalhes/services/apoio_service.dart';
import 'package:versalhes/services/perfume_service.dart';

import 'package:versalhes/main.dart';
import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/lista_produtos.dart';
import 'package:versalhes/widgets/rodape.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late AppState _appState;
  List<Perfume>? _lista;

  @override
  void initState() {
    super.initState();

    _appState = context.read<AppState>();
    _appState.addListener(atualizarLista);

    iniciarComponente();
  }

  Future<void> iniciarComponente() async {
    if (await atualizarOpcoesFiltro() == false) {
      return;
    }

    await atualizarLista();
  }

  Future<bool> atualizarOpcoesFiltro() async {
    try {
      if (_appState.marcas.isEmpty || _appState.tipos.isEmpty) {
        List<Marca> listaMarcas = await ApoioService.obterMarcas();
        List<Tipo> listaTipos = await ApoioService.obterTipos();

        _appState.gravarOpcoesFiltro(listaMarcas, listaTipos);
      }

      return true;
    } on ApiException catch (e) {
      if (!mounted) return false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.obterMensagem()),
          duration: const Duration(seconds: 5),
        ),
      );

      return false;
    }
  }

  Future<void> atualizarLista() async {
    try {
      final resultado = await PerfumeService.obterPerfumes(
        "",
        _appState.filtroMarcas,
        _appState.filtroTipos,
        "",
      );

      if (!mounted) return;

      setState(() {
        _lista = resultado;
      });
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.obterMensagem()),
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  @override
  void dispose() {
    _appState.removeListener(atualizarLista);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 217, 217),
      body: Column(
        children: [
          const Cabecalho(
            voltar: false,
            botoes: true,
            pesquisa: true,
            filtro: true,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: 150,
                    width: double.infinity,
                    margin: const EdgeInsets.fromLTRB(10, 25, 10, 10),
                    alignment: Alignment.center,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/banner.png',
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  if (_lista == null)
                    const Center(child: CircularProgressIndicator()),
                  if (_lista != null && _lista!.isEmpty)
                    const Center(
                      child: Column(
                        children: [
                          SizedBox(height: 10),
                          Text("Nenhum resultado encontrado."),
                        ],
                      ),
                    ),
                  if (_lista != null && _lista!.isNotEmpty)
                    ListaProdutos(lista: List.from(_lista!)),
                ],
              ),
            ),
          ),
          const Rodape(),
        ],
      ),
    );
  }
}

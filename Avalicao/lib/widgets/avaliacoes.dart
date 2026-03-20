import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:versalhes/main.dart';

import 'package:versalhes/models/avaliacao.dart';
import 'package:versalhes/services/api_exception.dart';
import 'package:versalhes/services/avaliacao_service.dart';

import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/lista_avaliacoes.dart';
import 'package:versalhes/widgets/rodape.dart';

class Avaliacoes extends StatefulWidget {
  const Avaliacoes({super.key});

  @override
  State<Avaliacoes> createState() => _AvaliacoesState();
}

class _AvaliacoesState extends State<Avaliacoes> {
  List<Avaliacao>? _lista;
  late AppState _appState;

  @override
  void initState() {
    super.initState();

    _appState = context.read<AppState>();

    atualizarLista();
  }

  Future<void> atualizarLista() async {
    try {
      final resultado = await AvaliacaoService.obterAvaliacoesCliente(
        _appState.token,
      );

      if (!mounted) return;

      setState(() {
        _lista = resultado;
      });

      if (_lista!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Não existem avaliações!"),
            duration: Duration(seconds: 5),
          ),
        );
      }
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.obterMensagem()),
          duration: const Duration(seconds: 5),
        ),
      );

      Navigator.pop(context);
    }
  }

  Future<void> excluirAvaliacao(int avaliacaiId) async {
    try {
      await AvaliacaoService.excluirAvaliacao(_appState.token, avaliacaiId);
      await atualizarLista();

      _appState.atualizarListeners();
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 217, 217),
      body: Column(
        children: [
          const Cabecalho(
            voltar: true,
            botoes: true,
            pesquisa: true,
            filtro: false,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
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
                    SingleChildScrollView(
                      child: ListaAvaliacoes(
                        lista: List.from(_lista!),
                        excluirAvaliacao: excluirAvaliacao,
                      ),
                    ),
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:versalhes/models/perfume.dart';
import 'package:versalhes/services/api_exception.dart';

import 'package:versalhes/services/perfume_service.dart';

import 'package:versalhes/main.dart';
import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/ordenacao.dart';
import 'package:versalhes/widgets/lista_produtos.dart';
import 'package:versalhes/widgets/rodape.dart';

class Pesquisa extends StatefulWidget {
  final String pesquisa;

  const Pesquisa({super.key, required this.pesquisa});

  @override
  State<Pesquisa> createState() => _Pesquisa();
}

class _Pesquisa extends State<Pesquisa> {
  late AppState _appState;
  List<Perfume>? _lista;

  @override
  void initState() {
    super.initState();

    _appState = context.read<AppState>();
    _appState.addListener(atualizarLista);

    atualizarLista();
  }

  Future<void> atualizarLista() async {
    try {
      final resultado = await PerfumeService.obterPerfumes(
        widget.pesquisa.toLowerCase(),
        [],
        [],
        _appState.ordenacao,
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
            voltar: true,
            botoes: true,
            pesquisa: true,
            filtro: false,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Resultados para \"${widget.pesquisa}\"",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(178, 0, 0, 0),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  barrierLabel: 'Popup',
                                  // ignore: deprecated_member_use
                                  barrierColor: Colors.black.withOpacity(0.5),
                                  builder: (context) {
                                    return StatefulBuilder(
                                      builder: (context, setState) {
                                        return const Ordenacao();
                                      },
                                    );
                                  },
                                );
                              },
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.arrow_upward_outlined,
                                    size: 12,
                                    color: Colors.blue.shade800,
                                  ),
                                  Transform.translate(
                                    offset: const Offset(-2, 0),
                                    child: Icon(
                                      Icons.arrow_downward_outlined,
                                      size: 12,
                                      color: Colors.blue.shade800,
                                    ),
                                  ),
                                  Text(
                                    'Ordenar',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.blue.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 3),
                            const Text(
                              'Mais relevantes',
                              style: TextStyle(
                                color: Color.fromARGB(132, 0, 0, 0),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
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

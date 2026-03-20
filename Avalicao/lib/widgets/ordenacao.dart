import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:versalhes/main.dart';

class Ordenacao extends StatefulWidget {
  const Ordenacao({super.key});

  @override
  State<Ordenacao> createState() => _OrdenacaoState();
}

class _OrdenacaoState extends State<Ordenacao> {
  late AppState _appState;
  late String _ordenacao;

  @override
  void initState() {
    super.initState();

    _appState = context.read<AppState>();
    _ordenacao = _appState.ordenacao;
  }

  void _alterarOrdenacao(String? valor) {
    if (valor == null) return;
    setState(() {
      _ordenacao = valor;
      _appState.gravarOrdenacao(valor);
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 0),
      child: Container(
        height: 300,
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    'Ordenar',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Radio<String>(
                            value: 'MaisRelevantes',
                            groupValue: _ordenacao,
                            onChanged: _alterarOrdenacao,
                            activeColor: Colors.blue,
                          ),
                          const Text(
                            'Mais Relevantes',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Radio<String>(
                            value: 'MaisAvaliados',
                            groupValue: _ordenacao,
                            onChanged: _alterarOrdenacao,
                            activeColor: Colors.blue,
                          ),
                          const Text(
                            'Mais Avaliados',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Radio<String>(
                            value: 'MaisVendidos',
                            groupValue: _ordenacao,
                            onChanged: _alterarOrdenacao,
                            activeColor: Colors.blue,
                          ),
                          const Text(
                            'Mais Vendidos',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Radio<String>(
                            value: 'MenosVendidos',
                            groupValue: _ordenacao,
                            onChanged: _alterarOrdenacao,
                            activeColor: Colors.blue,
                          ),
                          const Text(
                            'Menos Vendidos',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

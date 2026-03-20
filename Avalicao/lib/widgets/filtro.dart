import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:versalhes/main.dart';

class Filtro extends StatefulWidget {
  const Filtro({super.key});

  @override
  State<Filtro> createState() => _FiltroState();
}

class _FiltroState extends State<Filtro> {
  late AppState _appState;
  late List<int> _filtroMarcas = [];
  late List<int> _filtroTipos = [];

  @override
  void initState() {
    super.initState();

    try {
      _appState = context.read<AppState>();

      setState(() {
        _filtroMarcas = List.from(_appState.filtroMarcas);
        _filtroTipos = List.from(_appState.filtroTipos);
      });
    } on Exception {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Não foi possível carregar os filtros!"),
          duration: Duration(seconds: 5),
        ),
      );

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 140, top: 112),
      child: Center(
        child: Material(
          child: Container(
            width: 270,
            height: 692,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 270,
                  height: 60,
                  color: const Color.fromARGB(125, 112, 161, 235),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  child: const Text(
                    'Filtros',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 6),
                                child: Text(
                                  'Marca',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              ..._appState.marcas.map((marca) {
                                // int index = entry.key;
                                return Row(
                                  children: [
                                    Checkbox(
                                      value: _filtroMarcas.contains(marca.id),
                                      onChanged: (bool? value) {
                                        setState(() {
                                          if (value == true) {
                                            _filtroMarcas.add(marca.id);
                                          } else {
                                            _filtroMarcas.remove(marca.id);
                                          }
                                        });
                                      },
                                    ),
                                    Text(marca.nome),
                                  ],
                                );
                              }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 6),
                                child: Text(
                                  'Tipo',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              ..._appState.tipos.map((tipo) {
                                // int index = entry.key;
                                return Row(
                                  children: [
                                    Checkbox(
                                      value: _filtroTipos.contains(tipo.id),
                                      onChanged: (bool? value) {
                                        setState(() {
                                          if (value == true) {
                                            _filtroTipos.add(tipo.id);
                                          } else {
                                            _filtroTipos.remove(tipo.id);
                                          }
                                        });
                                      },
                                    ),
                                    Text(tipo.nome),
                                  ],
                                );
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            _appState.gravarFiltrosSelecionados([], []);

                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: 120,
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(8),
                              color: const Color.fromARGB(255, 255, 255, 255),
                            ),
                            child: const Text(
                              "Limpar",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            _appState.gravarFiltrosSelecionados(
                              _filtroMarcas,
                              _filtroTipos,
                            );

                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: 120,
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.blue.shade900,
                            ),
                            child: const Text(
                              "Aplicar",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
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

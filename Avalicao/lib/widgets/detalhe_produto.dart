import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:versalhes/config.dart';

import 'package:versalhes/models/avaliacao.dart';
import 'package:versalhes/models/perfume.dart';
import 'package:versalhes/services/api_exception.dart';

import 'package:versalhes/services/perfume_service.dart';
import 'package:versalhes/services/avaliacao_service.dart';

import 'package:versalhes/main.dart';
import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/estrelas.dart';
import 'package:versalhes/widgets/login.dart';
import 'package:versalhes/widgets/pontuacao.dart';
import 'package:versalhes/widgets/rodape.dart';

class DetalheProduto extends StatefulWidget {
  final int id;

  const DetalheProduto({super.key, required this.id});

  @override
  State<DetalheProduto> createState() => _DetalheProdutoState();
}

class _DetalheProdutoState extends State<DetalheProduto> {
  Perfume? _perfume;
  List<Avaliacao>? _lista;
  late AppState _appState;

  final TextEditingController comentarioController = TextEditingController();
  int _pontuacao = 1;

  @override
  void initState() {
    super.initState();

    _appState = context.read<AppState>();

    atualizarComponente();
  }

  Future<void> atualizarComponente() async {
    if (await atualizarDetalhes() == false) {
      if (!mounted) return;

      Navigator.pop(context);

      return;
    }

    await atualizarAvaliacoes();
  }

  Future<bool> atualizarDetalhes() async {
    try {
      final resultado = await PerfumeService.obterPerfume(widget.id);

      if (!mounted) return false;
      setState(() {
        _perfume = resultado;
      });

      return true;
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.obterMensagem()),
          duration: const Duration(seconds: 5),
        ),
      );

      return false;
    }
  }

  Future<void> atualizarAvaliacoes() async {
    try {
      final resultado = await AvaliacaoService.obterAvaliacoesPerfume(
        widget.id,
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

      setState(() {
        _lista = [];
      });
    }
  }

  Future<void> incluirAvaliacao() async {
    try {
      final descricao = comentarioController.text.trim();

      await AvaliacaoService.incluirAvaliacao(
        _appState.token,
        widget.id,
        descricao,
        _pontuacao,
      );

      comentarioController.clear();

      setState(() {
        _pontuacao = 1;
      });

      await atualizarComponente();

      _appState.atualizarListeners();
    } on ApiException catch (e) {
      String mensagem =
          e.codigo == 405
              ? "Este perfume já foi avaliado. Por favor, verifique!"
              : e.obterMensagem();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 5)),
      );
    }
  }

  @override
  void dispose() {
    comentarioController.dispose();
    super.dispose();
  }

  void alterarPontuacao(int pontuacao) {
    setState(() {
      _pontuacao = pontuacao;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_perfume == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final appState = Provider.of<AppState>(context, listen: false);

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
                  const SizedBox(height: 15),
                  if (_perfume != null)
                    Container(
                      constraints: const BoxConstraints(maxWidth: 380),
                      padding: const EdgeInsets.fromLTRB(15, 20, 15, 15),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 242, 242, 242),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 135,
                                height: 120,
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    217,
                                    217,
                                    217,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Image.network(
                                  Uri.http(
                                    Config.urlApi,
                                    "perfume/obter-imagem/${_perfume!.id}",
                                  ).toString(),
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text(
                                        _perfume!.nome,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8),
                                      child: Estrelas(
                                        pontuacao: _perfume!.mediaAvaliacao,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Text(
                            _perfume!.descricao,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 25),
                  Container(
                    constraints: const BoxConstraints(maxWidth: 380),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 242, 242, 242),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 8),
                          child: Text(
                            'Criar Comentário',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Pontuacao(alterarPontuacao: alterarPontuacao),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 40,
                                child: TextField(
                                  controller: comentarioController,
                                  decoration: InputDecoration(
                                    hintText: 'Escrever...',
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            GestureDetector(
                              onTap: () {
                                if (appState.token == "") {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Login(),
                                    ),
                                  );

                                  return;
                                }

                                if (comentarioController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "O campo de comentário é obrigatório.",
                                      ),
                                      duration: Duration(seconds: 3),
                                    ),
                                  );
                                  return;
                                }

                                incluirAvaliacao();
                              },
                              child: SvgPicture.asset(
                                'assets/images/enviar.svg',
                              ),
                            ),
                          ],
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
                          ListView(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children:
                                _lista!
                                    .map(
                                      (avaliacao) => CartaoComentario(
                                        avaliacao: avaliacao,
                                      ),
                                    )
                                    .toList(),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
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

class CartaoComentario extends StatelessWidget {
  final Avaliacao avaliacao;

  const CartaoComentario({super.key, required this.avaliacao});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          constraints: const BoxConstraints(maxWidth: 350),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/perfil_roxo.svg',
                      height: 34,
                    ),
                    const SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(avaliacao.cliente),
                        Estrelas(pontuacao: avaliacao.avaliacao),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  constraints: const BoxConstraints(
                    maxHeight: 250, // limita altura do comentário
                    minWidth: double.infinity,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Scrollbar(
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        child: Text(avaliacao.descricao),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

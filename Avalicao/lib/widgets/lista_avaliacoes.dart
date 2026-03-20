import 'package:flutter/material.dart';
import 'package:versalhes/config.dart';

import 'package:versalhes/models/avaliacao.dart';

import 'package:versalhes/widgets/estrelas.dart';
import 'package:versalhes/widgets/exclusao.dart';

class ListaAvaliacoes extends StatelessWidget {
  final Function(int) excluirAvaliacao;
  final List<Avaliacao> lista;

  const ListaAvaliacoes({
    super.key,
    required this.lista,
    required this.excluirAvaliacao,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: lista.length,
      itemBuilder: (context, index) {
        final avaliacao = lista[index];
        return CartaoAvaliacao(
          avaliacao: avaliacao,
          excluirAvaliacao: () => excluirAvaliacao(avaliacao.id),
        );
      },
    );
  }
}

class CartaoAvaliacao extends StatefulWidget {
  final Avaliacao avaliacao;
  final VoidCallback excluirAvaliacao;

  const CartaoAvaliacao({
    super.key,
    required this.avaliacao,
    required this.excluirAvaliacao,
  });

  @override
  State<CartaoAvaliacao> createState() => _CartaoAvaliacaoState();
}

class _CartaoAvaliacaoState extends State<CartaoAvaliacao> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 370),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 242, 242, 242),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 350),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 255, 255),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 80,
                    child: Image.network(
                      Uri.http(
                        Config.urlApi,
                        "perfume/obter-imagem/${widget.avaliacao.perfumeId}",
                      ).toString(),
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.avaliacao.perfume),
                        SizedBox(height: 5),
                        Estrelas(pontuacao: widget.avaliacao.avaliacao),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                constraints: const BoxConstraints(maxHeight: 200),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Scrollbar(
                    controller: _scrollController, // <-- associa o controller
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: _scrollController, // <-- associa aqui também
                      child: Text(widget.avaliacao.descricao),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue.shade900,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    showGeneralDialog(
                      context: context,
                      barrierDismissible: true,
                      barrierLabel: 'Popup',
                      // ignore: deprecated_member_use
                      barrierColor: Colors.black.withOpacity(0.5),
                      transitionDuration: const Duration(milliseconds: 300),
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return Exclusao(
                          excluirAvaliacao: widget.excluirAvaliacao,
                        );
                      },
                    );
                  },
                  child: const Text("Excluir"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

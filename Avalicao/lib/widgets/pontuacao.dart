import 'package:flutter/material.dart';

class Pontuacao extends StatefulWidget {
  final Function(int) alterarPontuacao;

  const Pontuacao({super.key, required this.alterarPontuacao});

  @override
  State<Pontuacao> createState() => _PontuacaoState();
}

class _PontuacaoState extends State<Pontuacao> {
  int _pontuacao = 1;

  atualizarPontuacao(int pontuacao) {
    setState(() {
      _pontuacao = pontuacao;
    });

    widget.alterarPontuacao(_pontuacao);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Row(
        children: [
          Estrela(
            pintar: _pontuacao >= 1,
            pontuacao: 1,
            atualizarPontuacao: atualizarPontuacao,
          ),
          const SizedBox(width: 7),
          Estrela(
            pintar: _pontuacao >= 2,
            pontuacao: 2,
            atualizarPontuacao: atualizarPontuacao,
          ),
          const SizedBox(width: 7),
          Estrela(
            pintar: _pontuacao >= 3,
            pontuacao: 3,
            atualizarPontuacao: atualizarPontuacao,
          ),
          const SizedBox(width: 7),
          Estrela(
            pintar: _pontuacao >= 4,
            pontuacao: 4,
            atualizarPontuacao: atualizarPontuacao,
          ),
          const SizedBox(width: 7),
          Estrela(
            pintar: _pontuacao == 5,
            pontuacao: 5,
            atualizarPontuacao: atualizarPontuacao,
          ),
        ],
      ),
    );
  }
}

class Estrela extends StatelessWidget {
  final bool pintar;
  final int pontuacao;
  final Function(int) atualizarPontuacao;

  const Estrela({
    super.key,
    required this.pintar,
    required this.pontuacao,
    required this.atualizarPontuacao,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        atualizarPontuacao(pontuacao);
      },
      child:
          pintar
              ? const Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.star,
                    color: Colors.yellow, // fundo amarelo
                  ),
                  Icon(
                    Icons.star_border,
                    color: Colors.black, // borda preta
                  ),
                ],
              )
              : const Icon(Icons.star_border_outlined),
    );
  }
}

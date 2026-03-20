import 'package:flutter/material.dart';

class Estrelas extends StatelessWidget {
  final int pontuacao;

  const Estrelas({super.key, required this.pontuacao});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Estrela(pintar: pontuacao >= 1),
        const SizedBox(width: 7),
        Estrela(pintar: pontuacao >= 2),
        const SizedBox(width: 7),
        Estrela(pintar: pontuacao >= 3),
        const SizedBox(width: 7),
        Estrela(pintar: pontuacao >= 4),
        const SizedBox(width: 7),
        Estrela(pintar: pontuacao == 5),
      ],
    );
  }
}

class Estrela extends StatelessWidget {
  final bool pintar;

  const Estrela({super.key, required this.pintar});

  @override
  Widget build(BuildContext context) {
    if (pintar) {
      return const Stack(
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
      );
    } else {
      return const Icon(Icons.star_border_outlined);
    }
  }
}

import 'package:flutter/material.dart';

class Rodape extends StatelessWidget {
  const Rodape({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 27,
      width: double.infinity,
      color: const Color.fromARGB(255, 19, 136, 243),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.centerLeft,
      child: const Text(
        "Acesse: www.versalhes.com.br",
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:versalhes/config.dart';

import 'package:versalhes/models/perfume.dart';

import 'package:versalhes/widgets/detalhe_produto.dart';
import 'package:versalhes/widgets/estrelas.dart';

class ListaProdutos extends StatelessWidget {
  final List<Perfume> lista;

  const ListaProdutos({super.key, required this.lista});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: lista.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        return CartaoProduto(perfume: lista[index]);
      },
    );
  }
}

class CartaoProduto extends StatelessWidget {
  final Perfume perfume;

  const CartaoProduto({super.key, required this.perfume});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetalheProduto(id: perfume.id),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 4,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              padding: const EdgeInsets.all(10),
              width: 140,
              height: 120,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 217, 217, 217),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.network(
                Uri.http(
                  Config.urlApi,
                  "perfume/obter-imagem/${perfume.id}",
                ).toString(),
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      perfume.nome,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 18),
              child: Estrelas(pontuacao: perfume.mediaAvaliacao),
            ),
          ],
        ),
      ),
    );
  }
}

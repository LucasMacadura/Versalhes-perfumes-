import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:versalhes/models/topico_ajuda.dart';

import 'package:versalhes/services/ajuda_service.dart';

class Ajuda extends StatefulWidget {
  const Ajuda({super.key});

  @override
  State<Ajuda> createState() => _AjudaState();
}

class _AjudaState extends State<Ajuda> {
  List<TopicoAjuda>? _lista;

  void abrirWhatsApp() async {
    final url = Uri.parse("https://wa.me/5511999999999");

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw "Não foi possível abrir o WhatsApp";
    }
  }

  @override
  void initState() {
    super.initState();

    atualizarLista();
  }

  Future<void> atualizarLista() async {
    try {
      final resultado = await AjudaService.obterTopicosAjuda();

      if (!mounted) return;

      setState(() {
        _lista = resultado;
      });
    } on Exception catch (e) {
      final mensagem = e
          .toString()
          .replaceFirst("Exception: ", "")
          .replaceFirst("Exception", "Erro não tratado!");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 5)),
      );

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ajuda / Suporte',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Icon(Icons.close, size: 30),
                  ),
                ],
              ),
              const SizedBox(height: 10),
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
              if (_lista != null)
                ..._lista!.map(
                  (topico) => Topico(
                    titulo: topico.titulo,
                    descricao: topico.descricao,
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Flexible(
                    child: Text(
                      'Não conseguiu resolver seu problema? Fale com um de nossos consultores:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        decoration: TextDecoration.none,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  GestureDetector(
                    onTap: () {
                      abrirWhatsApp();
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 110,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.blue.shade900,
                      ),
                      child: const Text(
                        "WhatsApp",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Topico extends StatefulWidget {
  final String titulo;
  final String descricao;

  const Topico({super.key, required this.titulo, required this.descricao});

  @override
  State<Topico> createState() => _TopicoState();
}

class _TopicoState extends State<Topico> {
  bool aberto = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              aberto = !aberto;
            });
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(
                aberto
                    ? 'assets/images/ajuda_aberta.svg'
                    : 'assets/images/ajuda_fechada.svg',
                height: 26,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    decoration: TextDecoration.none,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (aberto)
          Padding(
            padding: const EdgeInsets.only(left: 34, top: 8, bottom: 0),
            child: Text(
              widget.descricao,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                decoration: TextDecoration.none,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        const SizedBox(height: 15),
      ],
    );
  }
}

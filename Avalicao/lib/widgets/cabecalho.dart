import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:versalhes/main.dart';
import 'package:versalhes/widgets/avaliacoes.dart';
import 'package:versalhes/widgets/cadastro.dart';
import 'package:versalhes/widgets/login.dart';
import 'package:versalhes/widgets/ajuda.dart';
import 'package:versalhes/widgets/filtro.dart';
import 'package:versalhes/widgets/pesquisa.dart';

class Cabecalho extends StatefulWidget {
  final bool voltar;
  final bool botoes;
  final bool pesquisa;
  final bool filtro;

  const Cabecalho({
    super.key,
    required this.voltar,
    required this.botoes,
    required this.pesquisa,
    required this.filtro,
  });

  @override
  State<Cabecalho> createState() => _CabecalhoState();
}

class _CabecalhoState extends State<Cabecalho> with RouteAware {
  final TextEditingController _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    final icone =
        appState.token == ""
            ? 'assets/images/perfil_branco.svg'
            : 'assets/images/perfil_roxo.svg';

    return Container(
      color: const Color.fromARGB(255, 19, 136, 243),
      padding: const EdgeInsets.fromLTRB(8, 28, 8, 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  if (widget.voltar) {
                    Navigator.of(context).pop();
                  }
                },
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 45,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  "VERSALHES",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontFamily: 'serif',
                  ),
                ),
              ),
              (widget.botoes == false &&
                      widget.filtro == false &&
                      widget.pesquisa == false)
                  ? const SizedBox(width: 235)
                  : const SizedBox(width: 100),
              if (widget.botoes)
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (appState.token == "") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                          );
                        } else {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Avaliacoes(),
                            ),
                            (route) => route.isFirst,
                          );
                        }
                      },
                      child: const Icon(
                        Icons.star_outlined,
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        if (appState.token == "") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Cadastro(novo: false),
                            ),
                          );
                        }
                      },
                      child: Transform.translate(
                        offset: const Offset(0, 1),
                        child: SvgPicture.asset(icone, height: 31),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        showGeneralDialog(
                          context: context,
                          barrierDismissible: true,
                          barrierLabel: 'Popup',
                          // ignore: deprecated_member_use
                          barrierColor: Colors.black.withOpacity(0.5),
                          transitionDuration: const Duration(milliseconds: 300),
                          pageBuilder: (
                            context,
                            animation,
                            secondaryAnimation,
                          ) {
                            return const Ajuda();
                          },
                        );
                      },
                      child: const Icon(
                        Icons.help_outline_outlined,
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (widget.botoes) const SizedBox(height: 12),
          if (widget.botoes)
            Row(
              children: [
                if (widget.pesquisa)
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Pesquisa...",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                      ),
                      onSubmitted: (value) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Pesquisa(pesquisa: value),
                          ),
                        );
                      },
                    ),
                  ),
                if (widget.filtro) const SizedBox(width: 12),
                if (widget.filtro)
                  GestureDetector(
                    onTap: () {
                      showGeneralDialog(
                        context: context,
                        barrierDismissible: true,
                        barrierLabel: 'Popup',
                        // ignore: deprecated_member_use
                        barrierColor: Colors.black.withOpacity(0.5),
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (context, animation, secondaryAnimation) {
                          return const Align(
                            alignment:
                                Alignment.centerRight, // 👈 controla a posição
                            child: Filtro(),
                          );
                        },
                        transitionBuilder: (context, anim1, anim2, child) {
                          return SlideTransition(
                            position: Tween(
                              begin: const Offset(
                                1,
                                0,
                              ), // (X,Y) → começa fora da tela embaixo
                              end: const Offset(
                                0,
                                0,
                              ), // chega na posição normal
                            ).animate(anim1),
                            child: child,
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: const Center(
                        child: Icon(Icons.tune_outlined, size: 25),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

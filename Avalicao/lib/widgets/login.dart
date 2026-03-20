import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:versalhes/main.dart';
import 'package:versalhes/services/api_exception.dart';
import 'package:versalhes/services/cliente_service.dart';
import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/cadastro.dart';
import 'package:versalhes/widgets/recuperar_senha.dart';
import 'package:versalhes/widgets/rodape.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  Future<void> confirmarOperacao(BuildContext context) async {
    final appState = Provider.of<AppState>(context, listen: false);

    try {
      final email = emailController.text.trim();
      final senha = senhaController.text.trim();

      final String token = await ClienteService.validarCliente(email, senha);

      appState.gravarToken(token);

      if (!context.mounted) return;

      Navigator.pop(context);
    } on ApiException catch (e) {
      final mensagem =
          e.codigo == 404
              ? "Usuário não encontrado. Por favor, verifique os dados e tente novamente!"
              : e.obterMensagem();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 5)),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 217, 217, 217),
      body: Column(
        children: [
          const Cabecalho(
            voltar: true,
            botoes: false,
            pesquisa: false,
            filtro: false,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/perfil.png', width: 200),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("E-mail:"),
                      const SizedBox(height: 4),
                      TextField(
                        controller: emailController,
                        decoration: InputDecoration(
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
                    ],
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Senha:"),
                      const SizedBox(height: 4),
                      TextField(
                        controller: senhaController,
                        obscureText: true,
                        decoration: InputDecoration(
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
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              showGeneralDialog(
                                context: context,
                                barrierDismissible: true,
                                barrierLabel: 'Popup',
                                // ignore: deprecated_member_use
                                barrierColor: Colors.black.withOpacity(0.5),
                                transitionDuration: const Duration(
                                  milliseconds: 300,
                                ),
                                pageBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                ) {
                                  return const RecuperarSenha();
                                },
                              );
                            },
                            child: const Text(
                              'Esqueceu a senha?',
                              style: TextStyle(
                                color: Colors.black,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      confirmarOperacao(context);
                    },
                    child: Container(
                      width: 113,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: const Color.fromARGB(255, 0, 19, 193),
                      ),
                      child: const Center(
                        child: Text(
                          "Continuar",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Não se cadastrou ainda?"),
                      const SizedBox(width: 5),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Cadastro(novo: true),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'cadastre-se',
                          style: TextStyle(
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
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

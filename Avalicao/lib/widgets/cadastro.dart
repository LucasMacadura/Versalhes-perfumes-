import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:versalhes/main.dart';

import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import 'package:versalhes/models/cliente.dart';

import 'package:versalhes/services/api_exception.dart';
import 'package:versalhes/services/cliente_service.dart';

import 'package:versalhes/widgets/cabecalho.dart';
import 'package:versalhes/widgets/sair.dart';
import 'package:versalhes/widgets/rodape.dart';

class Cadastro extends StatefulWidget {
  final bool novo;

  const Cadastro({super.key, required this.novo});

  @override
  State<Cadastro> createState() => _CadastroState();
}

class _CadastroState extends State<Cadastro> {
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController dataNascimentoController =
      TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmacaoController = TextEditingController();

  String _sexo = "M";

  late AppState _appState;

  final cpfMask = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final telefoneMask = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final dataMask = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  Future<void> carregarCliente() async {
    try {
      Cliente cliente = await ClienteService.obterCliente(_appState.token);

      setState(() {
        cpfController.text = cliente.cpf;
        nomeController.text = cliente.nome;
        dataNascimentoController.text = cliente.dataNascimento;
        telefoneController.text = cliente.telefone;
        emailController.text = cliente.email;
        _sexo = cliente.sexo;
      });
    } on ApiException catch (e) {
      final mensagem =
          e.codigo == 404
              ? "Cliente não encontrado. Por favor, verifique os dados e tente novamente!"
              : e.obterMensagem();

      if (!context.mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 5)),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _appState = context.read<AppState>();

    if (!widget.novo) {
      carregarCliente();
    }
  }

  Future<void> confirmarOperacao(BuildContext context) async {
    try {
      final cpf = cpfController.text.trim();
      final nome = nomeController.text.trim();
      final dataNascimento = dataNascimentoController.text.trim();
      final telefone = telefoneController.text.trim();
      final email = emailController.text.trim();
      final senha = senhaController.text.trim();
      final confirmacao = confirmacaoController.text.trim();

      if (senha != confirmacao) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("A confirmação não confere com a senha digitada!"),
            duration: Duration(seconds: 5),
          ),
        );

        return;
      }

      Cliente cliente = Cliente(
        cpf: cpf,
        nome: nome,
        dataNascimento: dataNascimento,
        sexo: _sexo,
        telefone: telefone,
        email: email,
        senha: senha,
      );

      if (widget.novo) {
        await ClienteService.incluirCliente(cliente);

        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Cliente cadastrado com sucesso!"),
            duration: const Duration(seconds: 5),
          ),
        );
      } else {
        await ClienteService.alterarCliente(_appState.token, cliente);
      }

      if (!context.mounted) return;

      Navigator.pop(context);
    } on ApiException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.obterMensagem()),
          duration: const Duration(seconds: 5),
        ),
      );
    }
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
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  Image.asset('assets/images/perfil.png', width: 150),
                  const SizedBox(height: 60),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Nome Completo:"),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 180,
                                child: TextField(
                                  controller: nomeController,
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
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("E-mail:"),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 180,
                                child: TextField(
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
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Data de nascimento:"),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 140,
                                child: TextField(
                                  controller: dataNascimentoController,
                                  inputFormatters: [dataMask],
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
                              ),
                            ],
                          ),
                          const SizedBox(height: 26),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("CPF:"),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 152,
                                child: TextField(
                                  controller: cpfController,
                                  inputFormatters: [cpfMask],
                                  keyboardType: TextInputType.number,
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
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(width: 30),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Telefone:"),
                              const SizedBox(height: 4),
                              SizedBox(
                                width: 165,
                                child: TextField(
                                  controller: telefoneController,
                                  inputFormatters: [telefoneMask],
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
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          const Text("Gênero:"),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Radio<String>(
                                    value: "M",
                                    // ignore: deprecated_member_use
                                    groupValue: _sexo,
                                    // ignore: deprecated_member_use
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() {
                                          _sexo = value;
                                        });
                                      }
                                    },
                                  ),
                                  const Text("Masculino"),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Radio<String>(
                                    value: "F",
                                    // ignore: deprecated_member_use
                                    groupValue: _sexo,
                                    // ignore: deprecated_member_use
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() {
                                          _sexo = value;
                                        });
                                      }
                                    },
                                  ),
                                  const Text("Feminino"),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (widget.novo)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Senha:"),
                                const SizedBox(height: 4),
                                SizedBox(
                                  width: 180,
                                  child: TextField(
                                    controller: senhaController,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text("Confirmar a senha:"),
                                const SizedBox(height: 4),
                                SizedBox(
                                  width: 180,
                                  child: TextField(
                                    controller: confirmacaoController,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 45),
                  if (widget.novo)
                    GestureDetector(
                      onTap: () {
                        confirmarOperacao(context);
                      },
                      child: Container(
                        width: 113,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.blue.shade900,
                        ),
                        child: const Center(
                          child: Text(
                            "Salvar Dados",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  if (!widget.novo)
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            confirmarOperacao(context);
                          },
                          child: Container(
                            width: 85,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.edit_outlined, size: 22),
                                SizedBox(width: 2),
                                Text(
                                  "Alterar",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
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
                                return const Sair();
                              },
                            );
                          },
                          child: Container(
                            width: 80,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.blue.shade900,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/images/sair.svg',
                                  height: 16,
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  "Sair",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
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

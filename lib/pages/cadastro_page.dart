import 'package:flutter/material.dart';
import 'home_page.dart'; // Import da HomePage

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarSenhaController = TextEditingController();
  
  bool _carregando = false;
  bool _senhaVisivel = false;
  bool _confirmarSenhaVisivel = false;

  // FUNÇÃO para validar nome
  String? _validarNome(String? nome) {
    if (nome == null || nome.isEmpty) {
      return 'Digite seu nome completo';
    } else if (nome.length < 2) {
      return 'Nome muito curto';
    }
    return null;
  }

  // FUNÇÃO para validar email
  String? _validarEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Digite seu email';
    } else if (!email.contains('@')) {
      return 'Email inválido';
    }
    return null;
  }

  // FUNÇÃO para validar senha
  String? _validarSenha(String? senha) {
    if (senha == null || senha.isEmpty) {
      return 'Digite sua senha';
    } else if (senha.length < 6) {
      return 'Senha deve ter 6+ caracteres';
    }
    return null;
  }

  // FUNÇÃO para validar confirmação de senha
  String? _validarConfirmarSenha(String? senha) {
    if (senha == null || senha.isEmpty) {
      return 'Confirme sua senha';
    } else if (senha != _senhaController.text) {
      return 'Senhas não coincidem';
    }
    return null;
  }

  void _fazerCadastro() {
    // VALIDAÇÃO de todos os campos
    if (_validarNome(_nomeController.text) != null) {
      _mostrarMensagem('Digite um nome válido');
      return;
    }

    if (_validarEmail(_emailController.text) != null) {
      _mostrarMensagem('Digite um email válido');
      return;
    }

    if (_validarSenha(_senhaController.text) != null) {
      _mostrarMensagem('Senha deve ter 6+ caracteres');
      return;
    }

    if (_validarConfirmarSenha(_confirmarSenhaController.text) != null) {
      _mostrarMensagem('As senhas não coincidem');
      return;
    }

    setState(() {
      _carregando = true;
    });

    // Simula processo de cadastro
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _carregando = false;
      });
      
      _mostrarMensagem('✅ Cadastro realizado com sucesso!');
      
      // Navega para HomePage após cadastro
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      });
    });
  }

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Color(0xFFF7931A),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFFF7931A)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Criar Conta',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SizedBox(height: 20),
                
                // CAMPO NOME COMPLETO
                TextFormField(
                  controller: _nomeController,
                  decoration: InputDecoration(
                    labelText: 'Nome completo',
                    labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                    prefixIcon: Icon(Icons.person, color: Color(0xFFF7931A)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFF7931A)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 20),

                // CAMPO EMAIL
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                    prefixIcon: Icon(Icons.email, color: Color(0xFFF7931A)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFF7931A)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 20),

                // CAMPO SENHA
                TextFormField(
                  controller: _senhaController,
                  obscureText: !_senhaVisivel,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                    prefixIcon: Icon(Icons.lock, color: Color(0xFFF7931A)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _senhaVisivel ? Icons.visibility : Icons.visibility_off,
                        color: Color(0xFFF7931A),
                      ),
                      onPressed: () {
                        setState(() {
                          _senhaVisivel = !_senhaVisivel;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFF7931A)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 20),

                // CAMPO CONFIRMAR SENHA
                TextFormField(
                  controller: _confirmarSenhaController,
                  obscureText: !_confirmarSenhaVisivel,
                  decoration: InputDecoration(
                    labelText: 'Confirmar senha',
                    labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                    prefixIcon: Icon(Icons.lock_outline, color: Color(0xFFF7931A)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _confirmarSenhaVisivel ? Icons.visibility : Icons.visibility_off,
                        color: Color(0xFFF7931A),
                      ),
                      onPressed: () {
                        setState(() {
                          _confirmarSenhaVisivel = !_confirmarSenhaVisivel;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFF7931A)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 40),

                // BOTÃO CADASTRAR
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _carregando ? null : _fazerCadastro,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF7931A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _carregando
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'CADASTRAR',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
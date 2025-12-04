import 'package:flutter/material.dart';
import 'cadastro_page.dart';
import 'home_page.dart'; 
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool _carregando = false;
  bool _senhaVisivel = false;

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

  void _fazerLogin() {
    // VALIDAÇÃO com IF/ELSE
    if (_validarEmail(_emailController.text) != null) {
      _mostrarMensagem('Digite um email válido');
      return;
    }

    if (_validarSenha(_senhaController.text) != null) {
      _mostrarMensagem('Senha deve ter 6+ caracteres');
      return;
    }

    setState(() {
      _carregando = true;
    });

    // Simula processo de login
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _carregando = false;
      });

      // IF/ELSE para verificar login
      if (_emailController.text == "teste@email.com" && _senhaController.text == "123456") {
        _mostrarMensagem('✅ Login realizado!');
        
        // Navega para HomePage após mensagem de sucesso
        Future.delayed(Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        });
      } else {
        _mostrarMensagem('❌ Use: teste@email.com / 123456');
      }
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

  void _irParaCadastro() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CadastroPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF363434),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 60),
                
                // LOGO E TÍTULO
                Icon(
                  Icons.attach_money,
                  size: 80,
                  color: Color(0xFFF7931A),
                ),
                SizedBox(height: 20),
                Text(
                  'FinTrack',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF7931A),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Controle suas finanças',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFFB0B0B0),
                  ),
                ),
                SizedBox(height: 50),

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
                SizedBox(height: 30),

                // BOTÃO LOGIN
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _carregando ? null : _fazerLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF7931A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _carregando
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'ENTRAR',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: 25),

                // DIVISOR
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey[700])),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'ou',
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey[700])),
                  ],
                ),
                SizedBox(height: 25),

                // LINK CADASTRO
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Não tem uma conta? ',
                      style: TextStyle(
                        color: Color(0xFFB0B0B0),
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: _irParaCadastro,
                      child: Text(
                        'Cadastre-se',
                        style: TextStyle(
                          color: Color(0xFFF7931A),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
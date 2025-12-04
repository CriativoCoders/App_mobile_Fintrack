import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Meu Perfil',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFFF7931A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO E NOME
            CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFF7931A),
              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Talita Silva',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'talita@email.com',
              style: TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 32),

            // OPÇÕES DO PERFIL
            Card(
              color: Color(0xFF424242),
              child: Column(
                children: [
                  _itemPerfil('Editar Perfil', Icons.edit),
                  _itemPerfil('Metas Financeiras', Icons.flag),
                  _itemPerfil('Categorias', Icons.category),
                  _itemPerfil('Exportar Dados', Icons.download),
                  _itemPerfil('Configurações', Icons.settings),
                  _itemPerfil('Sair', Icons.logout, cor: Colors.red),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemPerfil(String titulo, IconData icone, {Color? cor}) {
    return ListTile(
      leading: Icon(icone, color: cor ?? Color(0xFFF7931A)),
      title: Text(
        titulo,
        style: TextStyle(color: Colors.white),
      ),
      trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFB0B0B0), size: 16),
      onTap: () {
        // Aqui vamos implementar as ações depois
      },
    );
  }
}
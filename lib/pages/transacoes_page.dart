import 'package:flutter/material.dart';

class TransacoesPage extends StatefulWidget {
  const TransacoesPage({super.key});

  @override
  State<TransacoesPage> createState() => _TransacoesPageState();
}

class _TransacoesPageState extends State<TransacoesPage> {
  // LISTA de todas as transações
  final List<Map<String, dynamic>> _todasTransacoes = [
    {
      'descricao': 'Salário',
      'valor': 3500.00,
      'data': '10/12/2024',
      'tipo': 'receita',
      'categoria': 'Trabalho',
    },
    {
      'descricao': 'Mercado',
      'valor': 250.00,
      'data': '09/12/2024',
      'tipo': 'despesa', 
      'categoria': 'Alimentação',
    },
    {
      'descricao': 'Internet',
      'valor': 120.00,
      'data': '08/12/2024',
      'tipo': 'despesa',
      'categoria': 'Casa',
    },
    {
      'descricao': 'Aluguel',
      'valor': 800.00,
      'data': '05/12/2024',
      'tipo': 'despesa',
      'categoria': 'Casa',
    },
    {
      'descricao': 'Freelance',
      'valor': 800.00,
      'data': '05/12/2024',
      'tipo': 'receita',
      'categoria': 'Trabalho',
    },
    {
      'descricao': 'Restaurante',
      'valor': 85.00,
      'data': '03/12/2024',
      'tipo': 'despesa',
      'categoria': 'Alimentação',
    },
  ];

  String _formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Todas as Transações',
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
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _todasTransacoes.length,
        itemBuilder: (context, index) {
          final transacao = _todasTransacoes[index];
          return Card(
            color: Color(0xFF424242),
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: transacao['tipo'] == 'receita' 
                    ? Colors.green.withOpacity(0.2)
                    : Colors.red.withOpacity(0.2),
                child: Icon(
                  transacao['tipo'] == 'receita' 
                      ? Icons.arrow_upward 
                      : Icons.arrow_downward,
                  color: transacao['tipo'] == 'receita' ? Colors.green : Colors.red,
                ),
              ),
              title: Text(
                transacao['descricao'],
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${transacao['data']} • ${transacao['categoria']}',
                style: TextStyle(color: Color(0xFFB0B0B0)),
              ),
              trailing: Text(
                '${transacao['tipo'] == 'receita' ? '+' : '-'} ${_formatarMoeda(transacao['valor'])}',
                style: TextStyle(
                  color: transacao['tipo'] == 'receita' ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
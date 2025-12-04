import '/pages/nova_meta_page.dart';
import 'package:flutter/material.dart';

class MetasPage extends StatefulWidget {
  const MetasPage({super.key});

  @override
  State<MetasPage> createState() => _MetasPageState();
}

class _MetasPageState extends State<MetasPage> {
  final List<Map<String, dynamic>> _metas = [
    {
      'id': '1',
      'titulo': 'Viagem para Praia',
      'valorMeta': 3000.00,
      'valorAtual': 1500.00,
      'dataLimite': '2024-12-31',
      'categoria': 'Lazer',
      'cor': Colors.blue,
      'icone': Icons.beach_access,
    },
    {
      'id': '2', 
      'titulo': 'Notebook Novo',
      'valorMeta': 2500.00,
      'valorAtual': 800.00,
      'dataLimite': '2024-10-15',
      'categoria': 'Trabalho',
      'cor': Colors.green,
      'icone': Icons.laptop,
    },
    {
      'id': '3',
      'titulo': 'Reserva de Emergência',
      'valorMeta': 10000.00,
      'valorAtual': 3500.00,
      'dataLimite': '2025-06-30', 
      'categoria': 'Investimentos',
      'cor': Colors.orange,
      'icone': Icons.security,
    },
  ];

  // FUNÇÃO para calcular progresso
  double _calcularProgresso(double meta, double atual) {
    return atual / meta;
  }

  // FUNÇÃO para formatar moeda
  String _formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2)}';
  }

  // FUNÇÃO para formatar data
  String _formatarData(String data) {
    return data.split('-').reversed.join('/');
  }

  // FUNÇÃO para navegar para nova meta
  void _irParaNovaMeta() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NovaMetaPage()),
    ).then((_) {
      // Atualiza a lista quando voltar
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Minhas Metas',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFF7931A)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Color(0xFFF7931A)),
            onPressed: _irParaNovaMeta,
          ),
        ],
      ),
      body: _metas.isEmpty ? _buildSemMetas() : _buildListaMetas(),
      floatingActionButton: FloatingActionButton(
        onPressed: _irParaNovaMeta,
        backgroundColor: const Color(0xFFF7931A),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // WIDGET: Tela quando não há metas
  Widget _buildSemMetas() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.flag,
            size: 80,
            color: const Color(0xFFB0B0B0),
          ),
          const SizedBox(height: 20),
          const Text(
            'Nenhuma meta criada',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Crie sua primeira meta financeira!',
            style: TextStyle(
              color: Color(0xFFB0B0B0),
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: _irParaNovaMeta,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF7931A),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text(
              'Criar Primeira Meta',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: Lista de metas
  Widget _buildListaMetas() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _metas.length,
      itemBuilder: (context, index) {
        final meta = _metas[index];
        final progresso = _calcularProgresso(meta['valorMeta'], meta['valorAtual']);
        final porcentagem = (progresso * 100).round();
        
        return _buildCardMeta(meta, progresso, porcentagem);
      },
    );
  }

  // WIDGET: Card individual da meta
  Widget _buildCardMeta(Map<String, dynamic> meta, double progresso, int porcentagem) {
    return Card(
      color: const Color(0xFF424242),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CABEÇALHO DA META
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: meta['cor'].withOpacity(0.2),
                  child: Icon(meta['icone'], color: meta['cor']),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meta['titulo'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meta['categoria'],
                        style: const TextStyle(
                          color: Color(0xFFB0B0B0),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // BOTÕES DE AÇÃO
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Color(0xFFB0B0B0)),
                  onSelected: (value) {
                    _gerenciarMeta(value, meta);
                  },
                  itemBuilder: (BuildContext context) => [
                    const PopupMenuItem<String>(
                      value: 'editar',
                      child: Text('Editar Meta'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'adicionar',
                      child: Text('Adicionar Valor'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'concluir',
                      child: Text('Marcar como Concluída'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'excluir',
                      child: Text('Excluir Meta', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // BARRA DE PROGRESSO
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$porcentagem% concluído',
                      style: const TextStyle(
                        color: Color(0xFFB0B0B0),
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '${_formatarMoeda(meta['valorAtual'])} / ${_formatarMoeda(meta['valorMeta'])}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progresso,
                  backgroundColor: Colors.grey[800],
                  color: progresso >= 1.0 ? Colors.green : const Color(0xFFF7931A),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // DATA LIMITE E STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Data limite: ${_formatarData(meta['dataLimite'])}',
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 12,
                  ),
                ),
                if (progresso >= 1.0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.check, size: 12, color: Colors.green),
                        SizedBox(width: 4),
                        Text(
                          'Concluída',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // FUNÇÃO: Gerenciar ações da meta
  void _gerenciarMeta(String acao, Map<String, dynamic> meta) {
    switch (acao) {
      case 'editar':
        _editarMeta(meta);
        break;
      case 'adicionar':
        _adicionarValorMeta(meta);
        break;
      case 'concluir':
        _concluirMeta(meta);
        break;
      case 'excluir':
        _excluirMeta(meta);
        break;
    }
  }

  // FUNÇÃO: Editar meta
  void _editarMeta(Map<String, dynamic> meta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF424242),
        title: const Text(
          'Editar Meta',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Funcionalidade em desenvolvimento...',
          style: TextStyle(color: Color(0xFFB0B0B0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFFF7931A))),
          ),
        ],
      ),
    );
  }

  // FUNÇÃO: Adicionar valor à meta
  void _adicionarValorMeta(Map<String, dynamic> meta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF424242),
        title: const Text(
          'Adicionar Valor',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Funcionalidade em desenvolvimento...',
          style: TextStyle(color: Color(0xFFB0B0B0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFFF7931A))),
          ),
        ],
      ),
    );
  }

  // FUNÇÃO: Concluir meta
  void _concluirMeta(Map<String, dynamic> meta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF424242),
        title: const Text(
          'Meta Concluída! 🎉',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Parabéns! Você alcançou sua meta: ${meta['titulo']}',
          style: const TextStyle(color: Color(0xFFB0B0B0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFFF7931A))),
          ),
        ],
      ),
    );
  }

  // FUNÇÃO: Excluir meta
  void _excluirMeta(Map<String, dynamic> meta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF424242),
        title: const Text(
          'Excluir Meta',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Tem certeza que deseja excluir a meta "${meta['titulo']}"?',
          style: const TextStyle(color: Color(0xFFB0B0B0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: Color(0xFFB0B0B0))),
          ),
          TextButton(
            onPressed: () {
              // Aqui vamos implementar a exclusão depois
              Navigator.pop(context);
            },
            child: const Text('Excluir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
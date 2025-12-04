import 'nova_meta_page.dart';
import 'nova_transacao_page.dart';
import 'perfil_page.dart';
import 'transacoes_page.dart';
import 'estatisticas_page.dart';
import 'metas_page.dart';
import '../temp/database/database_helper.dart';
import '../temp/models/transacao.dart';
import 'package:flutter/material.dart';
import 'estatisticas_page.dart';
import 'metas_page.dart';
import '../temp/database/database_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ATRIBUTOS ATUALIZADOS
  double _saldoAtual = 0.0;
  double _receitasMes = 0.0;
  double _despesasMes = 0.0;
  List<Transacao> _transacoesRecentes = []; // AGORA É LISTA DE TRANSAÇÃO
  final DatabaseHelper _dbHelper = DatabaseHelper(); // INSTÂNCIA DO BANCO

  @override
  void initState() {
    super.initState();
    _carregarDados(); // CARREGA DADOS DO BANCO AO INICIAR
  }

  // FUNÇÃO PARA CARREGAR DADOS DO BANCO
  void _carregarDados() async {
    try {
      // CARREGA TRANSAÇÕES RECENTES
      final transacoes = await _dbHelper.getTransacoesRecentes();
      
      // CARREGA TOTAIS
      final totais = await _dbHelper.getTotais();
      
      setState(() {
        _transacoesRecentes = transacoes;
        _saldoAtual = totais['saldo']!;
        _receitasMes = totais['receitas']!;
        _despesasMes = totais['despesas']!;
      });
    } catch (e) {
      print('Erro ao carregar dados: $e');
    }
  }

  // FUNÇÃO PARA ATUALIZAR APÓS ADICIONAR TRANSAÇÃO
  void _atualizarDados() {
    _carregarDados();
  }

  // FUNÇÃO para navegar para outras telas (ATUALIZADA)
  void _irParaEstatisticas() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EstatisticasPage()),
    );
  }

  void _irParaTransacoes() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TransacoesPage()),
    );
  }

  void _irParaPerfil() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PerfilPage()),
    );
  }

  void _adicionarTransacao() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NovaTransacaoPage()),
    ).then((_) {
      // ATUALIZA OS DADOS QUANDO VOLTAR DA TELA DE TRANSAÇÃO
      _atualizarDados();
    });
  }

  void _irParaMetas() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MetasPage()),
    );
  }

  void _irParaNovaMeta() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NovaMetaPage()),
    );
  }

  @override
  void didChangeDependencies() {
  super.didChangeDependencies();
  // Recarrega quando a tela recebe foco novamente
  _carregarDados();
}

  // FUNÇÃO para formatar valor em Reais
  String _formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2)}';
  }

  // FUNÇÃO para formatar data
  String _formatarData(DateTime data) {
    return '${data.day}/${data.month}/${data.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'FinTrack',
          style: TextStyle(
            color: Color(0xFFF7931A),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.flag, color: Color(0xFFF7931A)),
            onPressed: _irParaMetas,
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart, color: Color(0xFFF7931A)),
            onPressed: _irParaEstatisticas,
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Color(0xFFF7931A)),
            onPressed: _irParaPerfil,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARD SALDO ATUAL
            Card(
              color: const Color(0xFF424242),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Saldo Atual',
                      style: TextStyle(
                        color: Color(0xFFB0B0B0),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatarMoeda(_saldoAtual),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // RECEITAS
                        Column(
                          children: [
                            const Text(
                              'Receitas',
                              style: TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _formatarMoeda(_receitasMes),
                              style: const TextStyle(
                                color: Colors.green,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        // DESPESAS
                        Column(
                          children: [
                            const Text(
                              'Despesas',
                              style: TextStyle(
                                color: Color(0xFFB0B0B0),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _formatarMoeda(_despesasMes),
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // BOTÕES RÁPIDOS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _adicionarTransacao,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF7931A),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text(
                      'Nova Transação',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _irParaNovaMeta,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF424242),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: Color(0xFFF7931A)),
                    ),
                    icon: const Icon(Icons.flag, color: Color(0xFFF7931A)),
                    label: const Text(
                      'Nova Meta',
                      style: TextStyle(
                        color: Color(0xFFF7931A),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // TRANSAÇÕES RECENTES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Transações Recentes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: _irParaTransacoes,
                  child: const Text(
                    'Ver Todas',
                    style: TextStyle(
                      color: Color(0xFFF7931A),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // LISTA DE TRANSAÇÕES (ATUALIZADA)
            Column(
              children: _transacoesRecentes.map((transacao) {
                return Card(
                  color: const Color(0xFF424242),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: transacao.tipo == 'receita' 
                          ? Colors.green.withOpacity(0.2)
                          : Colors.red.withOpacity(0.2),
                      child: Icon(
                        transacao.tipo == 'receita' 
                            ? Icons.arrow_upward 
                            : Icons.arrow_downward,
                        color: transacao.tipo == 'receita' ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(
                      transacao.descricao,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${_formatarData(transacao.data)} • ${transacao.categoria}',
                      style: const TextStyle(color: Color(0xFFB0B0B0)),
                    ),
                    trailing: Text(
                      '${transacao.tipo == 'receita' ? '+' : '-'} ${_formatarMoeda(transacao.valor)}',
                      style: TextStyle(
                        color: transacao.tipo == 'receita' ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            // MENSAGEM QUANDO NÃO HÁ TRANSAÇÕES
            if (_transacoesRecentes.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'Nenhuma transação cadastrada\nClique em "Nova Transação" para começar!',
                  style: TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
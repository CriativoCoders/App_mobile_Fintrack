// lib/pages/nova_transacao_page.dart
import 'package:flutter/material.dart';
import '../temp/database/database_helper.dart';
import '../temp/models/transacao.dart';

class NovaTransacaoPage extends StatefulWidget {
  const NovaTransacaoPage({super.key});

  @override
  State<NovaTransacaoPage> createState() => _NovaTransacaoPageState();
}

class _NovaTransacaoPageState extends State<NovaTransacaoPage> {
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _valorController = TextEditingController();
  final TextEditingController _dataController = TextEditingController();
  final TextEditingController _observacaoController = TextEditingController();
  
  String _tipoSelecionado = 'despesa';
  String _categoriaSelecionada = 'Alimentação';
  DateTime _dataSelecionada = DateTime.now();
  
  bool _carregando = false;

  final List<String> _categorias = [
    'Alimentação', 'Transporte', 'Casa', 'Saúde', 'Educação', 
    'Lazer', 'Trabalho', 'Investimentos', 'Outros'
  ];

  @override
  void initState() {
    super.initState();
    _dataController.text = _formatarData(_dataSelecionada);
  }

  // FUNÇÃO para salvar transação no SQLite
  void _salvarTransacao() async {
    if (_descricaoController.text.isEmpty || _valorController.text.isEmpty) {
      _mostrarMensagem('Preencha todos os campos obrigatórios');
      return;
    }

    double valor = double.tryParse(_valorController.text.replaceAll(',', '.')) ?? 0;
    if (valor <= 0) {
      _mostrarMensagem('Digite um valor válido');
      return;
    }

    setState(() {
      _carregando = true;
    });

    // CRIA OBJETO TRANSAÇÃO
    final novaTransacao = Transacao(
      descricao: _descricaoController.text,
      valor: valor,
      tipo: _tipoSelecionado,
      categoria: _categoriaSelecionada,
      data: _dataSelecionada,
    );

    // SALVA NO BANCO
    try {
      final dbHelper = DatabaseHelper();
      await dbHelper.insertTransacao(novaTransacao);
      
      _mostrarMensagem('✅ Transação salva com sucesso!');
      
      // VOLTA PARA HOME APÓS SALVAR
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context, true); // Retorna true para indicar sucesso
      });
    } catch (e) {
      _mostrarMensagem('❌ Erro ao salvar transação: $e');
    } finally {
      if (mounted) {
        setState(() {
          _carregando = false;
        });
      }
    }
  }

  // FUNÇÃO para selecionar data
  void _selecionarData() async {
    final DateTime? data = await showDatePicker(
      context: context,
      initialDate: _dataSelecionada,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFF7931A),
              onPrimary: Colors.white,
              surface: Color(0xFF424242),
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: const Color(0xFF363434),
          ),
          child: child!,
        );
      },
    );

    if (data != null) {
      setState(() {
        _dataSelecionada = data;
        _dataController.text = _formatarData(data);
      });
    }
  }

  // FUNÇÃO para formatar data
  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/${data.month.toString().padLeft(2, '0')}/${data.year}';
  }

  // FUNÇÃO para mostrar mensagens
  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: const Color(0xFFF7931A),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // FUNÇÃO para limpar formulário
  void _limparFormulario() {
    _descricaoController.clear();
    _valorController.clear();
    _observacaoController.clear();
    setState(() {
      _tipoSelecionado = 'despesa';
      _categoriaSelecionada = 'Alimentação';
      _dataSelecionada = DateTime.now();
      _dataController.text = _formatarData(_dataSelecionada);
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
          'Nova Transação',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFFF7931A)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Color(0xFFF7931A)),
            onPressed: _limparFormulario,
            tooltip: 'Limpar formulário',
          ),
        ],
      ),
      body: _carregando ? _buildLoading() : _buildFormulario(),
    );
  }

  // WIDGET: Tela de carregamento
  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Color(0xFFF7931A)),
          SizedBox(height: 16),
          Text(
            'Salvando transação...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: Formulário principal
  Widget _buildFormulario() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // CARD RESUMO DA TRANSAÇÃO
          _buildCardResumo(),
          const SizedBox(height: 20),

          // TIPO (Receita/Despesa)
          _buildCardTipo(),
          const SizedBox(height: 16),

          // DESCRIÇÃO
          _buildCampoDescricao(),
          const SizedBox(height: 16),

          // VALOR
          _buildCampoValor(),
          const SizedBox(height: 16),

          // DATA
          _buildCampoData(),
          const SizedBox(height: 16),

          // CATEGORIA
          _buildCardCategoria(),
          const SizedBox(height: 16),

          // OBSERVAÇÃO
          _buildCampoObservacao(),
          const SizedBox(height: 30),

          // BOTÕES
          _buildBotoesAcao(),
        ],
      ),
    );
  }

  // WIDGET: Card de resumo
  Widget _buildCardResumo() {
    double valor = double.tryParse(_valorController.text.replaceAll(',', '.')) ?? 0;
    
    return Card(
      color: const Color(0xFF424242),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              _tipoSelecionado == 'receita' 
                  ? Icons.arrow_upward 
                  : Icons.arrow_downward,
              size: 40,
              color: _tipoSelecionado == 'receita' ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 12),
            Text(
              _descricaoController.text.isEmpty 
                  ? 'Nova Transação' 
                  : _descricaoController.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            if (_valorController.text.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                '${_tipoSelecionado == 'receita' ? '+' : '-'} R\$ ${valor.toStringAsFixed(2)}',
                style: TextStyle(
                  color: _tipoSelecionado == 'receita' ? Colors.green : Colors.red,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              _categoriaSelecionada,
              style: const TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: Card de tipo (Receita/Despesa)
  Widget _buildCardTipo() {
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tipo de Transação*',
              style: TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _botaoTipo(
                    'Despesa',
                    Icons.arrow_downward,
                    Colors.red,
                    'despesa',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _botaoTipo(
                    'Receita',
                    Icons.arrow_upward,
                    Colors.green,
                    'receita',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: Botão de tipo
  Widget _botaoTipo(String texto, IconData icone, Color cor, String tipo) {
    final bool selecionado = _tipoSelecionado == tipo;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _tipoSelecionado = tipo;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selecionado ? cor.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selecionado ? cor : const Color(0xFFB0B0B0),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icone, color: selecionado ? cor : const Color(0xFFB0B0B0), size: 24),
            const SizedBox(height: 8),
            Text(
              texto,
              style: TextStyle(
                color: selecionado ? cor : const Color(0xFFB0B0B0),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: Campo de descrição
  Widget _buildCampoDescricao() {
    return TextField(
      controller: _descricaoController,
      decoration: const InputDecoration(
        labelText: 'Descrição*',
        labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
        hintText: 'Ex: Supermercado, Salário, Conta de Luz...',
        hintStyle: TextStyle(color: Color(0xFF666666)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFF7931A)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        prefixIcon: Icon(Icons.description, color: Color(0xFFF7931A)),
      ),
      style: const TextStyle(color: Colors.white),
      onChanged: (value) => setState(() {}),
    );
  }

  // WIDGET: Campo de valor
  Widget _buildCampoValor() {
    return TextField(
      controller: _valorController,
      decoration: const InputDecoration(
        labelText: 'Valor (R\$)*',
        labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
        hintText: '0,00',
        hintStyle: TextStyle(color: Color(0xFF666666)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFF7931A)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        prefixIcon: Icon(Icons.attach_money, color: Color(0xFFF7931A)),
      ),
      style: const TextStyle(color: Colors.white, fontSize: 18),
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      onChanged: (value) => setState(() {}),
    );
  }

  // WIDGET: Campo de data
  Widget _buildCampoData() {
    return TextField(
      controller: _dataController,
      decoration: const InputDecoration(
        labelText: 'Data',
        labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFF7931A)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        prefixIcon: Icon(Icons.calendar_today, color: Color(0xFFF7931A)),
      ),
      style: const TextStyle(color: Colors.white),
      readOnly: true,
      onTap: _selecionarData,
    );
  }

  // WIDGET: Card de categoria
  Widget _buildCardCategoria() {
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Categoria*',
              style: TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _categoriaSelecionada,
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              dropdownColor: const Color(0xFF424242),
              style: const TextStyle(color: Colors.white),
              icon: const Icon(Icons.arrow_drop_down, color: Color(0xFFF7931A)),
              onChanged: (String? newValue) {
                setState(() {
                  _categoriaSelecionada = newValue!;
                });
              },
              items: _categorias.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: Campo de observação
  Widget _buildCampoObservacao() {
    return TextField(
      controller: _observacaoController,
      decoration: const InputDecoration(
        labelText: 'Observação (Opcional)',
        labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
        hintText: 'Adicione uma observação sobre esta transação...',
        hintStyle: TextStyle(color: Color(0xFF666666)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFF7931A)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        prefixIcon: Icon(Icons.note, color: Color(0xFFF7931A)),
      ),
      style: const TextStyle(color: Colors.white),
      maxLines: 3,
    );
  }

  // WIDGET: Botões de ação
  Widget _buildBotoesAcao() {
    return Row(
      children: [
        // BOTÃO CANCELAR
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: Color(0xFFF7931A)),
            ),
            child: const Text(
              'CANCELAR',
              style: TextStyle(
                color: Color(0xFFF7931A),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        
        // BOTÃO SALVAR
        Expanded(
          child: ElevatedButton(
            onPressed: _salvarTransacao,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF7931A),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'SALVAR',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _descricaoController.dispose();
    _valorController.dispose();
    _dataController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }
}
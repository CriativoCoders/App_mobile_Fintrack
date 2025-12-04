// lib/pages/nova_meta_page.dart
import 'package:flutter/material.dart';
// Importaremos o DatabaseHelper para metas depois

class NovaMetaPage extends StatefulWidget {
  const NovaMetaPage({super.key});

  @override
  State<NovaMetaPage> createState() => _NovaMetaPageState();
}

class _NovaMetaPageState extends State<NovaMetaPage> {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _valorMetaController = TextEditingController();
  final TextEditingController _valorInicialController = TextEditingController();
  final TextEditingController _dataLimiteController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();

  String _categoriaSelecionada = 'Geral';
  Color _corSelecionada = const Color(0xFFF7931A);
  IconData _iconeSelecionado = Icons.flag;
  DateTime? _dataSelecionada;

  final List<String> _categorias = [
    'Geral', 'Viagem', 'Casa', 'Veículo', 'Educação', 
    'Saúde', 'Lazer', 'Investimentos', 'Emergência', 'Outros'
  ];

  final List<Map<String, dynamic>> _icones = [
    {'icone': Icons.flag, 'nome': 'Meta'},
    {'icone': Icons.beach_access, 'nome': 'Praia'},
    {'icone': Icons.home, 'nome': 'Casa'},
    {'icone': Icons.directions_car, 'nome': 'Carro'},
    {'icone': Icons.school, 'nome': 'Educação'},
    {'icone': Icons.health_and_safety, 'nome': 'Saúde'},
    {'icone': Icons.movie, 'nome': 'Lazer'},
    {'icone': Icons.trending_up, 'nome': 'Investimentos'},
    {'icone': Icons.security, 'nome': 'Segurança'},
    {'icone': Icons.airplane_ticket, 'nome': 'Viagem'},
  ];

  final List<Color> _cores = [
    const Color(0xFFF7931A), // Laranja principal
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
  ];

  @override
  void initState() {
    super.initState();
    _valorInicialController.text = '0';
  }

  void _salvarMeta() {
    if (_tituloController.text.isEmpty || _valorMetaController.text.isEmpty) {
      _mostrarMensagem('Preencha os campos obrigatórios');
      return;
    }

    if (_dataSelecionada == null) {
      _mostrarMensagem('Selecione uma data limite');
      return;
    }

    double valorMeta = double.tryParse(_valorMetaController.text) ?? 0;
    double valorInicial = double.tryParse(_valorInicialController.text) ?? 0;

    if (valorMeta <= 0) {
      _mostrarMensagem('Digite um valor de meta válido');
      return;
    }

    // Aqui vamos salvar no banco depois
    final novaMeta = {
      'titulo': _tituloController.text,
      'valorMeta': valorMeta,
      'valorAtual': valorInicial,
      'dataLimite': _dataSelecionada!,
      'categoria': _categoriaSelecionada,
      'cor': _corSelecionada,
      'icone': _iconeSelecionado,
      'descricao': _descricaoController.text.isEmpty ? null : _descricaoController.text,
    };

    _mostrarMensagem('🎯 Meta criada com sucesso!');
    
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context);
    });
  }

  void _selecionarData() async {
    final DateTime? data = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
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
        _dataLimiteController.text = '${data.day}/${data.month}/${data.year}';
      });
    }
  }

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: const Color(0xFFF7931A),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Nova Meta',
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
            icon: const Icon(Icons.check, color: Color(0xFFF7931A)),
            onPressed: _salvarMeta,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // PREVIEW DA META
            _buildPreviewMeta(),
            const SizedBox(height: 20),

            // INFORMAÇÕES BÁSICAS
            _buildInformacoesBasicas(),
            const SizedBox(height: 20),

            // PERSONALIZAÇÃO
            _buildPersonalizacao(),
            const SizedBox(height: 20),

            // DESCRIÇÃO OPCIONAL
            _buildDescricao(),
            const SizedBox(height: 30),

            // BOTÃO SALVAR
            _buildBotaoSalvar(),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewMeta() {
    double valorMeta = double.tryParse(_valorMetaController.text) ?? 0;
    
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: _corSelecionada.withOpacity(0.2),
              child: Icon(_iconeSelecionado, size: 30, color: _corSelecionada),
            ),
            const SizedBox(height: 12),
            Text(
              _tituloController.text.isEmpty ? 'Título da Meta' : _tituloController.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _categoriaSelecionada,
              style: const TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 14,
              ),
            ),
            if (_valorMetaController.text.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'R\$ ${valorMeta.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Color(0xFFF7931A),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInformacoesBasicas() {
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informações Básicas',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // TÍTULO
            TextField(
              controller: _tituloController,
              decoration: const InputDecoration(
                labelText: 'Título da Meta*',
                labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
              ),
              style: const TextStyle(color: Colors.white),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // VALOR DA META
            TextField(
              controller: _valorMetaController,
              decoration: const InputDecoration(
                labelText: 'Valor da Meta (R\$)*',
                labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
                prefixText: 'R\$ ',
              ),
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              onChanged: (value) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // VALOR INICIAL
            TextField(
              controller: _valorInicialController,
              decoration: const InputDecoration(
                labelText: 'Valor Inicial (R\$)',
                labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
                prefixText: 'R\$ ',
                hintText: '0.00',
              ),
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),

            // DATA LIMITE
            TextField(
              controller: _dataLimiteController,
              decoration: const InputDecoration(
                labelText: 'Data Limite*',
                labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
                suffixIcon: Icon(Icons.calendar_today, color: Color(0xFFF7931A)),
              ),
              style: const TextStyle(color: Colors.white),
              readOnly: true,
              onTap: _selecionarData,
            ),
            const SizedBox(height: 16),

            // CATEGORIA
            DropdownButtonFormField<String>(
              value: _categoriaSelecionada,
              decoration: const InputDecoration(
                labelText: 'Categoria',
                labelStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
              ),
              dropdownColor: const Color(0xFF424242),
              style: const TextStyle(color: Colors.white),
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

  Widget _buildPersonalizacao() {
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Personalização',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // SELEÇÃO DE ÍCONE
            const Text(
              'Ícone:',
              style: TextStyle(color: Color(0xFFB0B0B0)),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _icones.length,
                itemBuilder: (context, index) {
                  final icone = _icones[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _iconeSelecionado = icone['icone'];
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _iconeSelecionado == icone['icone'] 
                            ? _corSelecionada.withOpacity(0.3)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _iconeSelecionado == icone['icone'] 
                              ? _corSelecionada
                              : Colors.grey[700]!,
                        ),
                      ),
                      child: Icon(
                        icone['icone'],
                        color: _iconeSelecionado == icone['icone'] 
                            ? _corSelecionada
                            : const Color(0xFFB0B0B0),
                        size: 24,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // SELEÇÃO DE COR
            const Text(
              'Cor:',
              style: TextStyle(color: Color(0xFFB0B0B0)),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _cores.map((cor) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _corSelecionada = cor;
                    });
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: cor,
                      shape: BoxShape.circle,
                      border: _corSelecionada == cor
                          ? Border.all(color: Colors.white, width: 2)
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescricao() {
    return Card(
      color: const Color(0xFF424242),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Descrição (Opcional)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(
                hintText: 'Descreva sua meta...',
                hintStyle: TextStyle(color: Color(0xFFB0B0B0)),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFF7931A)),
                ),
              ),
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBotaoSalvar() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _salvarMeta,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF7931A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'CRIAR META',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _valorMetaController.dispose();
    _valorInicialController.dispose();
    _dataLimiteController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }
}
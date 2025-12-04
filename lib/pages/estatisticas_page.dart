import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
class EstatisticasPage extends StatefulWidget {
  const EstatisticasPage({super.key});

  @override
  State<EstatisticasPage> createState() => _EstatisticasPageState();
}

class _EstatisticasPageState extends State<EstatisticasPage> {
  int _periodoSelecionado = 0; // 0=Semanal, 1=Mensal, 2=Anual
  
  // DADOS DE EXEMPLO - depois vamos conectar com Firebase
  final Map<String, double> _despesasPorCategoria = {
    'Alimentação': 450.00,
    'Transporte': 280.00,
    'Casa': 800.00,
    'Saúde': 120.00,
    'Lazer': 200.00,
    'Educação': 150.00,
    'Outros': 100.00,
  };

  final List<Map<String, dynamic>> _evolucaoMensal = [
    {'mes': 'Jan', 'receitas': 3000, 'despesas': 1800},
    {'mes': 'Fev', 'receitas': 3200, 'despesas': 2100},
    {'mes': 'Mar', 'receitas': 3500, 'despesas': 1900},
    {'mes': 'Abr', 'receitas': 3800, 'despesas': 2200},
    {'mes': 'Mai', 'receitas': 4000, 'despesas': 2400},
    {'mes': 'Jun', 'receitas': 4200, 'despesas': 2300},
  ];

  // FUNÇÃO para formatar moeda
  String _formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2)}';
  }

  // FUNÇÃO para calcular totais
  double get _totalDespesas {
    return _despesasPorCategoria.values.reduce((a, b) => a + b);
  }

  // FUNÇÃO para gerar cores do gráfico de pizza
  List<Color> get _coresGrafico {
    return [
      Color(0xFFF7931A), // Laranja principal
      Color(0xFF4CAF50), // Verde
      Color(0xFF2196F3), // Azul
      Color(0xFFFF9800), // Laranja
      Color(0xFF9C27B0), // Roxo
      Color(0xFF00BCD4), // Ciano
      Color(0xFF795548), // Marrom
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF363434),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Estatísticas',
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // SELEÇÃO DE PERÍODO
            Card(
              color: Color(0xFF424242),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _botaoPeriodo('Semanal', 0),
                    _botaoPeriodo('Mensal', 1),
                    _botaoPeriodo('Anual', 2),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // CARD RESUMO
            Card(
              color: Color(0xFF424242),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Resumo do Período',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _itemResumo('Receitas', 4200.00, Colors.green),
                        _itemResumo('Despesas', _totalDespesas, Colors.red),
                        _itemResumo('Saldo', 4200.00 - _totalDespesas, 
                            (4200.00 - _totalDespesas) >= 0 ? Colors.green : Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // GRÁFICO DE EVOLUÇÃO
            Card(
              color: Color(0xFF424242),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Evolução Mensal',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      height: 200,
                      child: LineChart(
                        LineChartData(
                          gridData: FlGridData(show: false),
                          titlesData: FlTitlesData(
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  return Text(
                                    _evolucaoMensal[value.toInt()]['mes'],
                                    style: TextStyle(
                                      color: Color(0xFFB0B0B0),
                                      fontSize: 12,
                                    ),
                                  );
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            // Linha das Receitas
                            LineChartBarData(
                              spots: _evolucaoMensal.asMap().entries.map((e) {
                                return FlSpot(
                                  e.key.toDouble(),
                                  e.value['receitas'].toDouble(),
                                );
                              }).toList(),
                              isCurved: true,
                              color: Colors.green,
                              barWidth: 3,
                              belowBarData: BarAreaData(show: false),
                            ),
                            // Linha das Despesas
                            LineChartBarData(
                              spots: _evolucaoMensal.asMap().entries.map((e) {
                                return FlSpot(
                                  e.key.toDouble(),
                                  e.value['despesas'].toDouble(),
                                );
                              }).toList(),
                              isCurved: true,
                              color: Colors.red,
                              barWidth: 3,
                              belowBarData: BarAreaData(show: false),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _legendaGrafico(Colors.green, 'Receitas'),
                        SizedBox(width: 20),
                        _legendaGrafico(Colors.red, 'Despesas'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // GRÁFICO DE PIZZA - DESPESAS POR CATEGORIA
            Card(
              color: Color(0xFF424242),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Despesas por Categoria',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      height: 200,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 2,
                          centerSpaceRadius: 40,
                          sections: _despesasPorCategoria.entries.toList().asMap().entries.map((e) {
                            final index = e.key;
                            final entry = e.value;
                            final percentage = (entry.value / _totalDespesas * 100).round();
                            
                            return PieChartSectionData(
                              color: _coresGrafico[index % _coresGrafico.length],
                              value: entry.value,
                              title: '$percentage%',
                              radius: 20,
                              titleStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    // LEGENDAS DAS CATEGORIAS
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _despesasPorCategoria.entries.toList().asMap().entries.map((e) {
                        final index = e.key;
                        final entry = e.value;
                        final percentage = (entry.value / _totalDespesas * 100).round();
                        
                        return _legendaCategoria(
                          _coresGrafico[index % _coresGrafico.length],
                          entry.key,
                          _formatarMoeda(entry.value),
                          percentage,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // LISTA DETALHADA DE CATEGORIAS
            Card(
              color: Color(0xFF424242),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detalhamento por Categoria',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Column(
                      children: _despesasPorCategoria.entries.toList().map((entry) {
                        final percentage = (entry.value / _totalDespesas * 100).round();
                        
                        return _itemCategoriaDetalhada(
                          entry.key,
                          _formatarMoeda(entry.value),
                          percentage,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET para botão de período
  Widget _botaoPeriodo(String texto, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _periodoSelecionado = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _periodoSelecionado == index ? Color(0xFFF7931A) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _periodoSelecionado == index ? Color(0xFFF7931A) : Color(0xFFB0B0B0),
          ),
        ),
        child: Text(
          texto,
          style: TextStyle(
            color: _periodoSelecionado == index ? Colors.white : Color(0xFFB0B0B0),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // WIDGET para item de resumo
  Widget _itemResumo(String titulo, double valor, Color cor) {
    return Column(
      children: [
        Text(
          titulo,
          style: TextStyle(
            color: Color(0xFFB0B0B0),
            fontSize: 14,
          ),
        ),
        SizedBox(height: 4),
        Text(
          _formatarMoeda(valor),
          style: TextStyle(
            color: cor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // WIDGET para legenda do gráfico
  Widget _legendaGrafico(Color cor, String texto) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: cor,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8),
        Text(
          texto,
          style: TextStyle(
            color: Color(0xFFB0B0B0),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // WIDGET para legenda de categoria
  Widget _legendaCategoria(Color cor, String categoria, String valor, int porcentagem) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: cor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 6),
          Text(
            '$categoria ($porcentagem%)',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET para item detalhado de categoria
  Widget _itemCategoriaDetalhada(String categoria, String valor, int porcentagem) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              categoria,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              valor,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '$porcentagem%',
              style: TextStyle(
                color: Color(0xFFB0B0B0),
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
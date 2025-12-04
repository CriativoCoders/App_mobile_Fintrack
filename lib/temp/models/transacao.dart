class Transacao {
  int? id;
  String descricao;
  double valor;
  String tipo; // 'receita' ou 'despesa'
  String categoria;
  DateTime data;
  String? observacao;

  Transacao({
    this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
    required this.data,
    this.observacao,
  });

  // Converte objeto para Map (para salvar no banco)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'descricao': descricao,
      'valor': valor,
      'tipo': tipo,
      'categoria': categoria,
      'data': data.millisecondsSinceEpoch,
      'observacao': observacao,
    };
  }

  // Cria objeto a partir de Map (vindo do banco)
  factory Transacao.fromMap(Map<String, dynamic> map) {
    return Transacao(
      id: map['id'],
      descricao: map['descricao'],
      valor: (map['valor'] is int) ? (map['valor'] as int).toDouble() : map['valor'],
      tipo: map['tipo'],
      categoria: map['categoria'],
      data: DateTime.fromMillisecondsSinceEpoch(map['data']),
      observacao: map['observacao'],
    );
  }
}
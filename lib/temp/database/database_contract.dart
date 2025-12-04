class DatabaseContract {
  // Nome das coleções no Firestore
  static const String transacoesColecao = 'transacoes';
  static const String usuariosColecao = 'usuarios';
  static const String metasColecao = 'metas';

  // Campos das transações
  static const String id = 'id';
  static const String descricao = 'descricao';
  static const String valor = 'valor';
  static const String tipo = 'tipo';
  static const String categoria = 'categoria';
  static const String data = 'data';
  static const String observacao = 'observacao';

  // Firestore cria coleções automaticamente
}
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transacao.dart';
import 'database_contract.dart';

class DatabaseHelper {
  // Singleton pattern - uma única instância
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? _currentUserId; // Vamos armazenar o ID do usuário logado

  // Definir o userId atual (chamar quando usuário fizer login)
  void setUserId(String userId) {
    _currentUserId = userId;
  }

  // ========== OPERAÇÕES CRUD COM FIRESTORE ==========

  // 1. INSERIR TRANSAÇÃO NO FIRESTORE
  Future<String> insertTransacao(Transacao transacao) async {
    if (_currentUserId == null) {
      throw Exception('Usuário não autenticado');
    }

    try {
      final docRef = await _firestore.collection('transacoes').add({
        DatabaseContract.descricao: transacao.descricao,
        DatabaseContract.valor: transacao.valor,
        DatabaseContract.tipo: transacao.tipo,
        DatabaseContract.categoria: transacao.categoria,
        DatabaseContract.data: transacao.data.millisecondsSinceEpoch,
        DatabaseContract.observacao: transacao.observacao,
        'userId': _currentUserId, // Campo extra para Firestore
        'createdAt': FieldValue.serverTimestamp(),
      });

      print('✅ Transação salva no Firestore: ${docRef.id}');
      return docRef.id; // Retorna o ID gerado pelo Firestore
    } catch (e) {
      print('❌ Erro ao salvar no Firestore: $e');
      throw Exception('Erro ao salvar transação: $e');
    }
  }

  // 2. BUSCAR TODAS AS TRANSAÇÕES DO USUÁRIO
  Future<List<Transacao>> getTransacoes() async {
    if (_currentUserId == null) {
      return [];
    }

    try {
      final querySnapshot = await _firestore
          .collection('transacoes')
          .where('userId', isEqualTo: _currentUserId)
          .orderBy(DatabaseContract.data, descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data();
        return Transacao(
          id: int.tryParse(doc.id), // Podemos usar o ID do Firestore
          descricao: data[DatabaseContract.descricao],
          valor: (data[DatabaseContract.valor] is int)
              ? (data[DatabaseContract.valor] as int).toDouble()
              : data[DatabaseContract.valor],
          tipo: data[DatabaseContract.tipo],
          categoria: data[DatabaseContract.categoria],
          data: DateTime.fromMillisecondsSinceEpoch(
              data[DatabaseContract.data]),
          observacao: data[DatabaseContract.observacao],
        );
      }).toList();
    } catch (e) {
      print('❌ Erro ao buscar transações: $e');
      return [];
    }
  }

  // 3. BUSCAR TRANSAÇÕES RECENTES (últimas 4)
  Future<List<Transacao>> getTransacoesRecentes() async {
    if (_currentUserId == null) {
      return [];
    }

    try {
      final querySnapshot = await _firestore
          .collection('transacoes')
          .where('userId', isEqualTo: _currentUserId)
          .orderBy(DatabaseContract.data, descending: true)
          .limit(4)
          .get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data();
        return Transacao(
          id: int.tryParse(doc.id),
          descricao: data[DatabaseContract.descricao],
          valor: (data[DatabaseContract.valor] is int)
              ? (data[DatabaseContract.valor] as int).toDouble()
              : data[DatabaseContract.valor],
          tipo: data[DatabaseContract.tipo],
          categoria: data[DatabaseContract.categoria],
          data: DateTime.fromMillisecondsSinceEpoch(
              data[DatabaseContract.data]),
          observacao: data[DatabaseContract.observacao],
        );
      }).toList();
    } catch (e) {
      print('❌ Erro ao buscar transações recentes: $e');
      return [];
    }
  }

  // 4. CALCULAR TOTAIS DO MÊS ATUAL (FIRESTORE)
  Future<Map<String, double>> getTotais() async {
    if (_currentUserId == null) {
      return {'saldo': 0, 'receitas': 0, 'despesas': 0};
    }

    try {
      final now = DateTime.now();
      final inicioMes = DateTime(now.year, now.month, 1);
      final fimMes = DateTime(now.year, now.month + 1, 0);

      // Buscar transações do mês
      final querySnapshot = await _firestore
          .collection('transacoes')
          .where('userId', isEqualTo: _currentUserId)
          .where(DatabaseContract.data,
              isGreaterThanOrEqualTo: inicioMes.millisecondsSinceEpoch)
          .where(DatabaseContract.data,
              isLessThanOrEqualTo: fimMes.millisecondsSinceEpoch)
          .get();

      double totalReceitas = 0.0;
      double totalDespesas = 0.0;

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        final valor = (data[DatabaseContract.valor] is int)
            ? (data[DatabaseContract.valor] as int).toDouble()
            : data[DatabaseContract.valor] as double;

        if (data[DatabaseContract.tipo] == 'receita') {
          totalReceitas += valor;
        } else {
          totalDespesas += valor;
        }
      }

      final saldoAtual = totalReceitas - totalDespesas;

      return {
        'saldo': saldoAtual,
        'receitas': totalReceitas,
        'despesas': totalDespesas,
      };
    } catch (e) {
      print('❌ Erro ao calcular totais: $e');
      return {'saldo': 0, 'receitas': 0, 'despesas': 0};
    }
  }

  // 5. EXCLUIR TRANSAÇÃO DO FIRESTORE
  Future<void> deleteTransacao(String firestoreId) async {
    try {
      await _firestore.collection('transacoes').doc(firestoreId).delete();
      print('✅ Transação excluída do Firestore: $firestoreId');
    } catch (e) {
      print('❌ Erro ao excluir transação: $e');
      throw Exception('Erro ao excluir transação: $e');
    }
  }

  // 6. ATUALIZAR TRANSAÇÃO NO FIRESTORE
  Future<void> updateTransacao(String firestoreId, Transacao transacao) async {
    try {
      await _firestore.collection('transacoes').doc(firestoreId).update({
        DatabaseContract.descricao: transacao.descricao,
        DatabaseContract.valor: transacao.valor,
        DatabaseContract.tipo: transacao.tipo,
        DatabaseContract.categoria: transacao.categoria,
        DatabaseContract.data: transacao.data.millisecondsSinceEpoch,
        DatabaseContract.observacao: transacao.observacao,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      print('✅ Transação atualizada no Firestore: $firestoreId');
    } catch (e) {
      print('❌ Erro ao atualizar transação: $e');
      throw Exception('Erro ao atualizar transação: $e');
    }
  }

  // 7. TESTAR CONEXÃO COM FIRESTORE
  Future<bool> testConnection() async {
    try {
      await _firestore
          .collection('connection_test')
          .doc('test')
          .set({'test': true, 'timestamp': FieldValue.serverTimestamp()});
      return true;
    } catch (e) {
      print('❌ Erro de conexão com Firestore: $e');
      return false;
    }
  }
}
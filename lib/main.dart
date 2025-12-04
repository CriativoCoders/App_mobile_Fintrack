import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinTrack',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF363434),
        primaryColor: const Color(0xFFF7931A),
      ),
      home: const TestConnectionPage(),
    );
  }
}

class TestConnectionPage extends StatefulWidget {
  const TestConnectionPage({super.key});

  @override
  State<TestConnectionPage> createState() => _TestConnectionPageState();
}

class _TestConnectionPageState extends State<TestConnectionPage> {
  bool _isConnected = false;
  String _message = 'Testando conexão...';

  @override
  void initState() {
    super.initState();
    _testFirestoreConnection();
  }

  Future<void> _testFirestoreConnection() async {
    try {
      final firestore = FirebaseFirestore.instance;
      
      // Testar escrita
      await firestore.collection('test_connection').doc('test').set({
        'message': 'Teste de conexão Flutter',
        'timestamp': FieldValue.serverTimestamp(),
      });
      
      // Testar leitura
      final doc = await firestore.collection('test_connection').doc('test').get();
      
      if (doc.exists) {
        setState(() {
          _isConnected = true;
          _message = '✅ Firebase Conectado!\nProjeto: fintrack-9bb98';
        });
      }
    } catch (e) {
      setState(() {
        _isConnected = false;
        _message = '❌ Erro: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF363434),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isConnected ? Icons.cloud_done : Icons.cloud_off,
                size: 80,
                color: _isConnected ? const Color(0xFFF7931A) : Colors.red,
              ),
              const SizedBox(height: 30),
              Text(
                'FinTrack',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFF7931A),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Gerenciador Financeiro Pessoal',
                style: TextStyle(
                  fontSize: 16,
                  color: const Color(0xFFB0B0B0),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF424242),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Status Firebase',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      _message,
                      style: TextStyle(
                        fontSize: 16,
                        color: _isConnected ? Colors.green : Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    if (_isConnected)
                      Column(
                        children: [
                          _infoItem('Projeto ID', 'fintrack-9bb98'),
                          _infoItem('App ID', '1:932400700004:android:e2298a190a9539ad6ddd71'),
                          _infoItem('Package', 'com.example.fintrack_app'),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _testFirestoreConnection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF7931A),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text(
                  'Testar Conexão Novamente',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            '$title: ',
            style: TextStyle(
              color: const Color(0xFFB0B0B0),
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
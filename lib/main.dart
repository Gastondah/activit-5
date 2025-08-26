// lib/main.dart
import 'package:flutter/material.dart';
import 'database/database_manager.dart';
import 'views/redacteurs_interface.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialisation de la base de données
  await DatabaseManager.instance.database;
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des rédacteurs',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const RedacteursInterface(),
    );
  }
}

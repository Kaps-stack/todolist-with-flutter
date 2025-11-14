import 'package:flutter/material.dart';
import '../services/database_manager.dart';
import 'notes_interfaces.dart';
import 'register.dart';
import '../modele/utilisateur.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _mdpController = TextEditingController();
  String message = '';

  final DatabaseManager _dbManager = DatabaseManager.instance;

  Future<void> Connexion() async {
    final utilisateur = await _dbManager.loginUser(
      _nomController.text.trim(),
      _mdpController.text.trim(),
    );

    if (utilisateur != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bienvenue ${utilisateur.nom} !')),
      );

      // Redirection vers NotesInterface en passant l'utilisateur
      Navigator.pushReplacementNamed(
        context,
        '/notes',
        arguments: utilisateur,
      );
    } else {
      setState(() {
        message = 'Nom ou mot de passe incorrect';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Notes',style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 42, 159, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Connexion', style: TextStyle(fontSize: 20, fontFamily: 'Roboto')),
            const SizedBox(height: 20),
            Center(child: Image.asset('assets/images/todolist.png', width: 150, height: 150)),
            const SizedBox(height: 20),
            Center(
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, spreadRadius: 2, offset: const Offset(0, 5))],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _nomController,
                      decoration: const InputDecoration(labelText: 'Nom d\'utilisateur', labelStyle: TextStyle(fontSize: 12, fontFamily: 'Roboto')),
                      style: const TextStyle(fontFamily: 'Roboto', fontSize: 15),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: _mdpController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Mot de passe', labelStyle: TextStyle(fontSize: 12, fontFamily: 'Roboto')),
                      style: const TextStyle(fontFamily: 'Roboto', fontSize: 15),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(onPressed: Connexion, child: const Text('Se connecter', style: TextStyle(fontFamily: 'Roboto', fontSize: 15))),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Vous n'avez pas de compte ?", style: TextStyle(fontFamily: 'Roboto', fontSize: 10)),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, '/register'),
                          child: const Text('Créer un compte', style: TextStyle(fontFamily: 'Roboto', fontSize: 10)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(message, style: const TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

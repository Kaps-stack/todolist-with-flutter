// ...existing code...
import 'package:flutter/material.dart';

import '../modele/utilisateur.dart';
import '../services/database_manager.dart';
import 'login.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _mdpController = TextEditingController();
  final TextEditingController _mdpConfirmController = TextEditingController();

  // Pour champ password
  bool _isObscure = true;
  bool _isObscureConfirm = true;

  final DatabaseManager _dbManager = DatabaseManager.instance;

  String message = '';

  Future<void> _register() async {
    final nom = _nomController.text.trim();
    final mdp = _mdpController.text.trim();
    final mdpConfirm = _mdpConfirmController.text.trim();

    if (nom.isEmpty || mdp.isEmpty || mdpConfirm.isEmpty) {
      setState(() => message = 'Remplis tous les champs.');
      return;
    }
    if (mdp != mdpConfirm) {
      setState(() => message = 'Les mots de passe ne correspondent pas.');
      return;
    }
    if (mdp.length < 4) {
      setState(
        () => message = 'Le mot de passe doit contenir au moins 4 caractères.',
      );
      return;
    }

    // Création de l'utilisateur (attention: mots de passe en clair pour l'instant)
    final utilisateur = Utilisateur(nom: nom, password: mdp);
    try {
      final id = await _dbManager.registerUser(utilisateur);
      if (id > 0) {
        // succès : aller à la page de connexion (remplace l'écran d'inscription)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Compte créé avec succès.')),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      } else {
        setState(() => message = 'Erreur lors de la création du compte.');
      }
    } catch (e) {
      setState(() => message = 'Erreur : ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Notes'),
        backgroundColor: const Color.fromARGB(255, 42, 159, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Créer un compte',
              style: TextStyle(fontFamily: 'Roboto', fontSize: 20),
            ),
            const SizedBox(height: 20),
            Center(
              child: Image.asset(
                'assets/images/todolist.png',
                width: 150,
                height: 150,
              ),
            ),
            Center(
              child: Container(
                width: 500,

                padding: EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: <Widget>[
                    TextField(
                      controller: _nomController,
                      decoration: const InputDecoration(
                        labelText: 'Nom d\'utilisateur',
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      style: TextStyle(fontFamily: 'Roboto', fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    // Champ mot de passe
                    TextField(
                      controller: _mdpController,
                      obscureText: _isObscure,
                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        labelStyle: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'Roboto',
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscure
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          },
                        ),
                      ),
                      style: const TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Champ confirmation mot de passe
                    TextField(
                      controller: _mdpConfirmController,
                      obscureText: _isObscureConfirm,
                      decoration: InputDecoration(
                        labelText: 'Confirmer le mot de passe',
                        labelStyle: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'Roboto',
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscureConfirm
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscureConfirm = !_isObscureConfirm;
                            });
                          },
                        ),
                      ),
                      style: const TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _register,
                      child: const Text(
                        'S\'inscrire',
                        style: TextStyle(fontFamily: 'Roboto', fontSize: 15),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Vous avez un compte  ?",
                          style: TextStyle(fontFamily: 'Roboto', fontSize: 10),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Se connecter'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            Text(message, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _mdpController.dispose();
    _mdpConfirmController.dispose();
    super.dispose();
  }
}

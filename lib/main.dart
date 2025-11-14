import 'package:flutter/material.dart';

import 'modele/utilisateur.dart';
import 'screens/login.dart';
import 'screens/notes_interfaces.dart';
import 'screens/register.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todolist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 42, 159, 255),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/notes': (context) {
          // Récupérer l'utilisateur passé en argument
          final utilisateur =
              ModalRoute.of(context)!.settings.arguments as Utilisateur;
          return NotesInterface(utilisateur: utilisateur);
        },
      },
    );
  }
}

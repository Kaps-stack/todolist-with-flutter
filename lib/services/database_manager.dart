
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todolist/modele/note.dart';

import '../modele/utilisateur.dart';

class DatabaseManager {
  static Database? _database;
  static const String _databaseName = 'todolist.db';
  static const int _databaseVersion = 1;

  // Table et colonnes pour utilisateurs
  static const String tableUtilisateurs = 'utilisateurs';
  static const String columnIdUser = 'id';
  static const String columnNomUser = 'nom';
  static const String columnPasswordUser = 'password';

  // Table et colonnes pour notes
  static const String tableNotes = 'notes';
  static const String columnIdNote = 'id';
  static const String columnNomNote = 'nom';
  

  // Singleton pour éviter les multiples instances
  DatabaseManager._privateConstructor();
  static final DatabaseManager instance = DatabaseManager._privateConstructor();

  // Getter pour la base de données
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Initialisation de la base de données
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  // Création des tables utilisateurs et notes (une seule méthode onCreate)
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableUtilisateurs (
        $columnIdUser INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnNomUser TEXT NOT NULL,
        $columnPasswordUser TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableNotes (
        $columnIdNote INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnNomNote TEXT NOT NULL
      )
    ''');
  }

  // Récupérer toutes les notes
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    List<Map<String, dynamic>> maps = await db.query(tableNotes);
    return List.generate(maps.length, (i) {
      return Note.fromMap(maps[i]);
    });
  }

   // Insérer une note
  Future<int> insertNote(Note note) async {
    final db = await database;
    return await db.insert(tableNotes, note.toMap());
  }


  
  // Mettre à jour une note
  Future<int> updateNote(Note note) async {
    final db = await database;
    return await db.update(
      tableNotes,
      note.toMap(),
      where: '$columnIdNote = ?',
      whereArgs: [note.id],
    );
  }

 // Supprimer une note
  Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete(
      tableNotes,
      where: '$columnIdNote = ?',
      whereArgs: [id],
    );
  }

  // créer un utilisateur
  Future<int> registerUser(Utilisateur utilisateur) async {
    final db = await database;
    return await db.insert(tableUtilisateurs, utilisateur.toMap());
  }

  // connexion / authentification
  Future<Utilisateur?> loginUser(String nom, String password) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableUtilisateurs,
      where: '$columnNomUser = ? AND $columnPasswordUser = ?',
      whereArgs: [nom, password],
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return Utilisateur.fromMap(maps.first);
    }
    return null;
  }

    // Fermer la base de données
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

}

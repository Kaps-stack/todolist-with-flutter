// lib/modele/redacteur.dart

class Utilisateur {
  // Attributs de la classe
  int? id; // Clé primaire avec auto-incrémentation
  String nom;
  String password;

  // Constructeur avec tous les attributs
  Utilisateur({
    this.id,
    required this.nom,
    required this.password,
  });

  // Constructeur sans l'attribut id (pour l'insertion)
  Utilisateur.sansId({
    required this.nom,
    required this.password,
  }) : id = null;

  // Méthode pour convertir un objet Utilisateur en Map
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nom': nom,
      'password': password,
    };
  }

  // Méthode pour créer un objet Utilisateur à partir d'un Map
  factory Utilisateur.fromMap(Map<String, dynamic> map) {
    return Utilisateur(
      id: map['id'],
      nom: map['nom'],
      password: map['password'],
    );
  }

  @override
  String toString() {
    return 'Utilisateur{id: $id, nom: $nom, password: $password}';
  }
}
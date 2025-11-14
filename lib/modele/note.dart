// lib/modele/redacteur.dart

class Note {
  // Attributs de la classe
  int? id; // Clé primaire avec auto-incrémentation
  String nom;


  // Constructeur avec tous les attributs
  Note({
    this.id,
    required this.nom,

  });

  // Constructeur sans l'attribut id (pour l'insertion)
  Note.sansId({
    required this.nom,
  }) : id = null; 

  // Méthode pour convertir un objet Note en Map
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nom': nom,
    };
  }

  // Méthode pour créer un objet Utilisateur à partir d'un Map
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      nom: map['nom'],
    );
  }

  @override
  String toString() {
    return 'Note{id: $id, nom: $nom}';
  }
}
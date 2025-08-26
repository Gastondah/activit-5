// lib/models/redacteur.dart

class Redacteur {
  final int? id;
  final String nom;
  final String prenom;
  final String email;

  // Constructeur principal pour les objets existants
  Redacteur({
    this.id,
    required this.nom,
    required this.prenom,
    required this.email,
  });

  // Constructeur pour les nouveaux objets sans ID
  Redacteur.sansId({
    required this.nom,
    required this.prenom,
    required this.email,
  }) : id = null;

  // Méthode pour convertir un Redacteur en Map
  Map<String, dynamic> toMap() {
    return {'id': id, 'nom': nom, 'prenom': prenom, 'email': email};
  }

  // Méthode statique pour créer un Redacteur à partir d'un Map
  static Redacteur fromMap(Map<String, dynamic> map) {
    return Redacteur(
      id: map['id'],
      nom: map['nom'],
      prenom: map['prenom'],
      email: map['email'],
    );
  }
}

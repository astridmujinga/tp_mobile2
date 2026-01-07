class Product {
  String id;
  String nom;
  String description;
  double prix;
  String categorie;

  Product({
    required this.id,
    required this.nom,
    required this.description,
    required this.prix,
    required this.categorie,
  });

  // Convertir en Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'categorie': categorie,
    };
  }

  // Créer un Product depuis un Map (depuis Firestore)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] ?? '',
      nom: map['nom'] ?? '',
      description: map['description'] ?? '',
      prix: (map['prix'] ?? 0.0).toDouble(),
      categorie: map['categorie'] ?? '',
    );
  }
}

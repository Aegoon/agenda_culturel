import '../domain/artiste.dart';

class ArtisteModel extends Artiste {
  const ArtisteModel({
    required super.id,
    required super.nom,
    required super.categorie,
    required super.description,
    required super.imageUrl,
  });

  factory ArtisteModel.fromJson(Map<String, dynamic> json) {
    return ArtisteModel(
      id: json['id'] as String,
      nom: json['nom'] as String,
      categorie: json['categorie'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}
import '../domain/lieu.dart';

class LieuModel extends Lieu {
  const LieuModel({
    required super.id,
    required super.nom,
    required super.ville,
    required super.adresse,
    required super.description,
    required super.imageUrl,
  });

  factory LieuModel.fromJson(Map<String, dynamic> json) {
    return LieuModel(
      id: json['id'] as String,
      nom: json['nom'] as String,
      ville: json['ville'] as String,
      adresse: json['adresse'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}
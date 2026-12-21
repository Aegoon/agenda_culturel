import '../domain/event.dart';


class EventModel extends Event {
  const EventModel({
    required super.id,
    required super.titre,
    required super.categorie,
    required super.date,
    required super.lieu,
    required super.prix,
    required super.placesDisponibles,
    required super.description,
    required super.imageUrl,
    super.artiste,
  });

factory EventModel.fromJson(Map<String ,dynamic> json){
  return EventModel(
  id: json['id'] as String, 
  titre: json['titre'] as String, 
  categorie: json['categorie'] as String, 
  date: DateTime.parse(json['date'] as String), 
  lieu: json['lieu'] as String, 
  prix: (json['prix'] as num).toDouble(), 
  placesDisponibles: json['placesDisponibles'] as int, 
  description: json['description'] as String, 
  imageUrl: json['imageUrl'] as String ,
  artiste: json['artiste'] as String?,
  );
}
}
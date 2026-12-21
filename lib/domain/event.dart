class Event {
  final String id;
  final String titre;
  final String categorie;
  final DateTime date;
  final String lieu;
  final double prix;
  final int placesDisponibles;
  final String description;
  final String imageUrl;
  final String? artiste;

  const Event({
    required this.id,
    required this.titre,
    required this.categorie,
    required this.date,
    required this.lieu,
    required this.prix,
    required this.placesDisponibles,
    required this.description,
    required this.imageUrl,
    this.artiste,
  });
}
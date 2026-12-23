import 'package:agenda_culturel/data/event_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final json = {
    'id': '1',
    'titre': 'Festival de musique',
    'categorie': 'Concert',
    'date': '2027-01-15T19:00:00',
    'lieu': 'Théâtre municipal',
    'prix': 50,
    'placesDisponibles': 100,
    'description': 'Description de test',
    'imageUrl': '',
  };

  test('EventModel.fromJson lit correctement un événement', () {
    final event = EventModel.fromJson(json);

    expect(event.titre, 'Festival de musique');
    expect(event.categorie, 'Concert');
    expect(event.date, DateTime(2027, 1, 15, 19, 0));
    expect(event.prix, 50.0);
    expect(event.placesDisponibles, 100);
    expect(event.artiste, isNull);
  });

  test('EventModel.fromJson accepte un prix à virgule et un artiste', () {
    final event = EventModel.fromJson({
      ...json,
      'prix': 12.5,
      'artiste': 'Orchestre andalou',
    });

    expect(event.prix, 12.5);
    expect(event.artiste, 'Orchestre andalou');
  });
}
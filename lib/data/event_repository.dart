import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain/event.dart';
import 'event_model.dart';

class EventRepository {
  static const String _url =
      'https://raw.githubusercontent.com/Aegoon/agenda_culturel/main/data/events.json';

  Future<List<Event>> fetchEvents() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode != 200) {
      throw Exception('Erreur de chargement : ${response.statusCode}');
    }

    final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
    return data
        .map((e) => EventModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
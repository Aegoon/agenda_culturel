import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/ticket.dart';

class TicketRepository {
  static const _key = 'tickets';

  Future<List<Ticket>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((s) => _fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Ticket> tickets) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      tickets.map((t) => jsonEncode(_toJson(t))).toList(),
    );
  }

  Map<String, dynamic> _toJson(Ticket t) => {
        'id': t.id,
        'eventId': t.eventId,
        'titre': t.titre,
        'lieu': t.lieu,
        'eventDate': t.eventDate.toIso8601String(),
        'quantite': t.quantite,
        'total': t.total,
        'reservedAt': t.reservedAt.toIso8601String(),
      };

  Ticket _fromJson(Map<String, dynamic> json) => Ticket(
        id: json['id'] as String,
        eventId: json['eventId'] as String,
        titre: json['titre'] as String,
        lieu: json['lieu'] as String,
        eventDate: DateTime.parse(json['eventDate'] as String),
        quantite: json['quantite'] as int,
        total: (json['total'] as num).toDouble(),
        reservedAt: DateTime.parse(json['reservedAt'] as String),
      );
}
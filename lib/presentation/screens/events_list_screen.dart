import 'package:flutter/material.dart';
import '../../domain/event.dart';
import '../widgets/event_card.dart';

class EventsListScreen extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Event> events;

  const EventsListScreen({
    super.key,
    required this.title,
    this.subtitle,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          if (subtitle != null && subtitle!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(subtitle!),
            ),
          if (events.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('Aucun événement pour le moment')),
            ),
          for (final e in events) EventCard(event: e),
        ],
      ),
    );
  }
}
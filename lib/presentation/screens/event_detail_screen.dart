import 'package:flutter/material.dart';
import '../../domain/event.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  String _formatDate(DateTime d) {
    final heure = d.hour.toString().padLeft(2, '0');
    final minute = d.minute.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year} à $heure:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(event.titre)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (event.imageUrl.isNotEmpty)
            Image.network(event.imageUrl, height: 200, fit: BoxFit.cover),
          Text(
            event.titre,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Chip(label: Text(event.categorie)),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: Text(_formatDate(event.date)),
          ),
          ListTile(
            leading: const Icon(Icons.place),
            title: Text(event.lieu),
          ),
          ListTile(
            leading: const Icon(Icons.payments),
            title: Text(
              event.prix == 0 ? 'Gratuit' : '${event.prix.toStringAsFixed(0)} MAD',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.event_seat),
            title: Text('${event.placesDisponibles} places disponibles'),
          ),
          const Divider(),
          Text(event.description),
        ],
      ),
    );
  }
}
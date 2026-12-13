import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/event.dart';
import '../providers/event_providers.dart';
import '../screens/event_detail_screen.dart';

class EventCard extends ConsumerWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(favoritesProvider).contains(event.id);

    return Card(
      child: ListTile(
        title: Text(event.titre),
        subtitle: Text(
          '${event.categorie} • ${event.lieu}\n'
          '${event.date.day}/${event.date.month}/${event.date.year}',
        ),
        isThreeLine: true,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetailScreen(event: event),
            ),
          );
        },
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              event.prix == 0
                  ? 'Gratuit'
                  : '${event.prix.toStringAsFixed(0)} MAD',
            ),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : null,
              ),
              onPressed: () =>
                  ref.read(favoritesProvider.notifier).toggle(event.id),
            ),
          ],
        ),
      ),
    );
  }
}
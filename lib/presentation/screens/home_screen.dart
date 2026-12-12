import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/event_providers.dart';
import '../../domain/event.dart';
import 'event_detail_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Agenda culturel')),
      body: eventsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Impossible de charger les événements'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.invalidate(eventsProvider),
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
        data: (events) => ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, index) {
            final e = events[index];
            return Card(
              child: ListTile(
                title: Text(e.titre),
                subtitle: Text(
                  '${e.categorie} • ${e.lieu}\n'
                  '${e.date.day}/${e.date.month}/${e.date.year}',
                ),
                isThreeLine: true,
                onTap: () {
                 Navigator.push(
                 context,
                 MaterialPageRoute(
                 builder: (context) => EventDetailScreen(event: e),
                    ),
                  );
                },
                trailing: Text(
                  e.prix == 0 ? 'Gratuit' : '${e.prix.toStringAsFixed(0)} MAD',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
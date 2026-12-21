import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/directory_providers.dart';
import '../widgets/thumb_image.dart';
import 'events_list_screen.dart';

class LieuxTab extends ConsumerWidget {
  const LieuxTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lieuxAsync = ref.watch(lieuxProvider);

    return lieuxAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Impossible de charger les lieux'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ref.invalidate(lieuxProvider),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
      data: (lieux) => ListView.builder(
        itemCount: lieux.length,
        itemBuilder: (context, index) {
          final lieu = lieux[index];
          final count = ref.watch(eventsOfLieuProvider(lieu.nom)).length;

          return ListTile(
            leading: ThumbImage(url: lieu.imageUrl, icon: Icons.place),
            title: Text(lieu.nom),
            subtitle: Text(
              '${lieu.ville} • $count ${count > 1 ? 'événements' : 'événement'}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EventsListScreen(
                    title: lieu.nom,
                    subtitle: '${lieu.adresse}\n\n${lieu.description}',
                    events: ref.read(eventsOfLieuProvider(lieu.nom)),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
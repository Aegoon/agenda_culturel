import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/directory_providers.dart';
import '../widgets/thumb_image.dart';
import 'events_list_screen.dart';

class ArtistesTab extends ConsumerWidget {
  const ArtistesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final artistesAsync = ref.watch(filteredArtistesProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Rechercher un artiste',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) =>
                ref.read(artisteQueryProvider.notifier).set(value),
          ),
        ),
        Expanded(
          child: artistesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Impossible de charger les artistes'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(artistesProvider),
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
            data: (artistes) {
              if (artistes.isEmpty) {
                return const Center(child: Text('Aucun artiste trouvé'));
              }
              return ListView.builder(
                itemCount: artistes.length,
                itemBuilder: (context, index) {
                  final artiste = artistes[index];
                  final count =
                      ref.watch(eventsOfArtisteProvider(artiste.nom)).length;

                  return ListTile(
                    leading: ThumbImage(
                      url: artiste.imageUrl,
                      icon: Icons.person,
                    ),
                    title: Text(artiste.nom),
                    subtitle: Text(
                      '${artiste.categorie} • $count '
                      '${count > 1 ? 'événements' : 'événement'}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EventsListScreen(
                            title: artiste.nom,
                            subtitle: artiste.description,
                            events: ref
                                .read(eventsOfArtisteProvider(artiste.nom)),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
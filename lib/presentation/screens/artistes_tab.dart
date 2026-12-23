import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/directory_providers.dart';
import '../theme/category_colors.dart';
import '../widgets/search_pill.dart';
import '../widgets/thumb_image.dart';
import 'events_list_screen.dart';

class ArtistesTab extends ConsumerWidget {
  const ArtistesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final artistesAsync = ref.watch(filteredArtistesProvider);

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Rechercher un artiste',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SearchPill(
            hint: 'Renseigner un artiste',
            onChanged: (value) =>
                ref.read(artisteQueryProvider.notifier).set(value),
          ),
        ),
        const SizedBox(height: 12),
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
                  final color = categoryColor(artiste.categorie);

                  return Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EventsListScreen(
                                title: artiste.nom,
                                subtitle: artiste.description,
                                events: ref.read(
                                    eventsOfArtisteProvider(artiste.nom)),
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                          child: Row(
                            children: [
                              ThumbImage(
                                url: artiste.imageUrl,
                                size: 96,
                                icon: Icons.person,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: color,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        artiste.categorie.toUpperCase(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      artiste.nom,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$count ${count > 1 ? 'événements' : 'événement'}',
                                      style: TextStyle(color: color),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                    ],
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
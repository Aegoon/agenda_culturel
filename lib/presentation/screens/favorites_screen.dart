import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/event_providers.dart';
import '../widgets/event_card.dart';
import '../widgets/black_app_bar.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider).value ?? [];
    final favoriteIds = ref.watch(favoritesProvider);
    final favorites =
        events.where((e) => favoriteIds.contains(e.id)).toList();

    return Scaffold(
      appBar: blackAppBar(title: 'Mes favoris'),
      body: favorites.isEmpty
          ? const Center(child: Text('Aucun favori pour le moment'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) =>
                  EventCard(event: favorites[index]),
            ),
    );
  }
}
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/event_repository.dart';
import '../../domain/event.dart';

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return EventRepository();
});

final eventsProvider = FutureProvider<List<Event>>((ref) {
  return ref.watch(eventRepositoryProvider).fetchEvents();
});

// Texte tapé dans la barre de recherche
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final searchQueryProvider =
    NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);

// Catégorie choisie (null = toutes les catégories)
class CategoryNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? value) => state = value;
}

final selectedCategoryProvider =
    NotifierProvider<CategoryNotifier, String?>(CategoryNotifier.new);

// Liste des catégories présentes dans les événements
final categoriesProvider = Provider<List<String>>((ref) {
  final events = ref.watch(eventsProvider).value ?? [];
  return events.map((e) => e.categorie).toSet().toList()..sort();
});

// Événements après application de la recherche et du filtre
final filteredEventsProvider = Provider<AsyncValue<List<Event>>>((ref) {
  final eventsAsync = ref.watch(eventsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final category = ref.watch(selectedCategoryProvider);

  return eventsAsync.whenData((events) {
    return events.where((e) {
      final matchTitle = e.titre.toLowerCase().contains(query);
      final matchCategory = category == null || e.categorie == category;
      return matchTitle && matchCategory;
    }).toList();
  });
});
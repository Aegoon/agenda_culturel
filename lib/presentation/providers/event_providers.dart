import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/event_repository.dart';
import '../../domain/event.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
// Filtre « gratuit seulement »
class FreeOnlyNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final freeOnlyProvider =
    NotifierProvider<FreeOnlyNotifier, bool>(FreeOnlyNotifier.new);

// Périodes proposées, avec leur durée (null = pas de limite)

// Événements après application de la recherche et du filtre
final filteredEventsProvider = Provider<AsyncValue<List<Event>>>((ref) {
  final eventsAsync = ref.watch(eventsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final category = ref.watch(selectedCategoryProvider);
  final freeOnly = ref.watch(freeOnlyProvider);

  return eventsAsync.whenData((events) {
    return events.where((e) {
      final matchTitle = e.titre.toLowerCase().contains(query);
      final matchCategory = category == null || e.categorie == category;
      final matchFree = !freeOnly || e.prix == 0;
      return matchTitle && matchCategory && matchFree;
    }).toList();
  });
});
// Identifiants des événements favoris, enregistrés sur l'appareil
class FavoritesNotifier extends Notifier<Set<String>> {
  static const _key = 'favorites';

  @override
  Set<String> build() {
    _load();
    return {};
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = (prefs.getStringList(_key) ?? []).toSet();
  }

  Future<void> toggle(String id) async {
    final updated = {...state};
    if (!updated.remove(id)) {
      updated.add(id);
    }
    state = updated;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, updated.toList());
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);
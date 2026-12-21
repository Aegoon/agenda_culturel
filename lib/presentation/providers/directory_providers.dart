import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/directory_repository.dart';
import '../../domain/artiste.dart';
import '../../domain/event.dart';
import '../../domain/lieu.dart';
import 'event_providers.dart';

final directoryRepositoryProvider = Provider<DirectoryRepository>((ref) {
  return DirectoryRepository();
});

final lieuxProvider = FutureProvider<List<Lieu>>((ref) {
  return ref.watch(directoryRepositoryProvider).fetchLieux();
});

final artistesProvider = FutureProvider<List<Artiste>>((ref) {
  return ref.watch(directoryRepositoryProvider).fetchArtistes();
});

// Texte tapé dans la recherche d'artistes
class ArtisteQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final artisteQueryProvider =
    NotifierProvider<ArtisteQueryNotifier, String>(ArtisteQueryNotifier.new);

final filteredArtistesProvider = Provider<AsyncValue<List<Artiste>>>((ref) {
  final artistesAsync = ref.watch(artistesProvider);
  final query = ref.watch(artisteQueryProvider).toLowerCase().trim();

  return artistesAsync.whenData((artistes) {
    return artistes
        .where((a) => a.nom.toLowerCase().contains(query))
        .toList();
  });
});

// Événements d'un lieu (reliés par le nom du lieu)
final eventsOfLieuProvider = Provider.family<List<Event>, String>((ref, nom) {
  final events = ref.watch(eventsProvider).value ?? [];
  return events.where((e) => e.lieu == nom).toList();
});

// Événements d'un artiste (reliés par le nom de l'artiste)
final eventsOfArtisteProvider =
    Provider.family<List<Event>, String>((ref, nom) {
  final events = ref.watch(eventsProvider).value ?? [];
  return events.where((e) => e.artiste == nom).toList();
});
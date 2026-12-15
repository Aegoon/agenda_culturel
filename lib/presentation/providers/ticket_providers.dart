import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/ticket_repository.dart';
import '../../domain/event.dart';
import '../../domain/ticket.dart';

final ticketRepositoryProvider = Provider<TicketRepository>((ref) {
  return TicketRepository();
});

class TicketsNotifier extends Notifier<List<Ticket>> {
  @override
  List<Ticket> build() {
    _load();
    return [];
  }

  Future<void> _load() async {
    state = await ref.read(ticketRepositoryProvider).load();
  }

  Future<void> reserve(Event event, int quantity) async {
    final ticket = Ticket(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      eventId: event.id,
      titre: event.titre,
      lieu: event.lieu,
      eventDate: event.date,
      quantite: quantity,
      total: event.prix * quantity,
      reservedAt: DateTime.now(),
    );
    state = [ticket, ...state];
    await ref.read(ticketRepositoryProvider).save(state);
  }
}

final ticketsProvider =
    NotifierProvider<TicketsNotifier, List<Ticket>>(TicketsNotifier.new);

// Nombre de places déjà réservées pour un événement donné
final bookedPlacesProvider = Provider.family<int, String>((ref, eventId) {
  return ref
      .watch(ticketsProvider)
      .where((t) => t.eventId == eventId)
      .fold<int>(0, (sum, t) => sum + t.quantite);
});
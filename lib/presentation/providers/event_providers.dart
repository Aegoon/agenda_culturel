import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/event_repository.dart';
import '../../domain/event.dart';

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return EventRepository();
});

final eventsProvider = FutureProvider<List<Event>>((ref) {
  return ref.watch(eventRepositoryProvider).fetchEvents();
});
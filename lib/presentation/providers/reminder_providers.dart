import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/notification_service.dart';
import '../../domain/event.dart';
import '../utils/short_date.dart';

// Associe l'id d'un événement au nombre de minutes de rappel avant l'événement
class RemindersNotifier extends Notifier<Map<String, int>> {
  static const _key = 'reminders';

  @override
  Map<String, int> build() {
    _load();
    return {};
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final map = <String, int>{};
    for (final s in prefs.getStringList(_key) ?? <String>[]) {
      final parts = s.split(':');
      if (parts.length == 2) {
        final minutes = int.tryParse(parts[1]);
        if (minutes != null) map[parts[0]] = minutes;
      }
    }
    state = map;
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      state.entries.map((e) => '${e.key}:${e.value}').toList(),
    );
  }

  // Transforme l'id texte d'un événement en numéro de notification
  int _notificationId(String eventId) {
    return eventId.codeUnits.fold<int>(0, (a, b) => (a * 31 + b) & 0x7fffffff);
  }

  // Renvoie null si tout va bien, sinon un message d'erreur à afficher
  Future<String?> setReminder(Event event, int minutesBefore) async {
    final service = NotificationService.instance;
    if (!service.isSupported) {
      return 'Les rappels fonctionnent seulement sur Android.';
    }

    final granted = await service.requestPermission();
    if (!granted) {
      return 'Autorise les notifications pour recevoir des rappels.';
    }

    final ok = await service.schedule(
      id: _notificationId(event.id),
      title: event.titre,
      body:
          '${event.lieu} • ${formatShortDate(event.date)} à ${formatTime(event.date)}',
      when: event.date.subtract(Duration(minutes: minutesBefore)),
    );
    if (!ok) {
      return 'Cet horaire de rappel est déjà passé.';
    }

    state = {...state, event.id: minutesBefore};
    await _save();
    return null;
  }

  Future<void> removeReminder(String eventId) async {
    await NotificationService.instance.cancel(_notificationId(eventId));
    state = {...state}..remove(eventId);
    await _save();
  }
}

final remindersProvider =
    NotifierProvider<RemindersNotifier, Map<String, int>>(
        RemindersNotifier.new);
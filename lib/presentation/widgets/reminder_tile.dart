import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/event.dart';
import '../providers/reminder_providers.dart';
import '../theme/app_colors.dart';

class ReminderTile extends ConsumerStatefulWidget {
  final Event event;

  const ReminderTile({super.key, required this.event});

  @override
  ConsumerState<ReminderTile> createState() => _ReminderTileState();
}

class _ReminderTileState extends ConsumerState<ReminderTile> {
  static const _options = {
    60: '1 heure avant',
    180: '3 heures avant',
    1440: '1 jour avant',
  };

  int _minutes = 60;

  Future<void> _toggle(bool enabled) async {
    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(remindersProvider.notifier);

    if (enabled) {
      final error = await notifier.setReminder(widget.event, _minutes);
      messenger.showSnackBar(SnackBar(content: Text(error ?? 'Rappel activé')));
    } else {
      await notifier.removeReminder(widget.event.id);
      messenger.showSnackBar(const SnackBar(content: Text('Rappel supprimé')));
    }
  }

  // Bouton temporaire pour tester rapidement (à supprimer à la fin)

  @override
  Widget build(BuildContext context) {
    final savedMinutes = ref.watch(remindersProvider)[widget.event.id];
    final active = savedMinutes != null;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: Colors.white,
            activeTrackColor: kAccent,
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text(
              'Me rappeler',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              active
                  ? 'Rappel : ${_options[savedMinutes] ?? '$savedMinutes min avant'}'
                  : 'Notification avant l\'événement',
            ),
            value: active,
            onChanged: _toggle,
          ),
          if (!active)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: DropdownButton<int>(
                value: _minutes,
                underline: const SizedBox(),
                items: [
                  for (final entry in _options.entries)
                    DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                ],
                onChanged: (value) => setState(() => _minutes = value ?? 60),
              ),
            ),
        ],
      ),
    );
  }
}
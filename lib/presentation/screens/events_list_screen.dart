import 'package:material_ui/material_ui.dart';
import '../../domain/event.dart';
import '../widgets/black_app_bar.dart';
import '../widgets/event_card.dart';

class EventsListScreen extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Event> events;

  const EventsListScreen({
    super.key,
    required this.title,
    this.subtitle,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: blackAppBar(),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                subtitle!,
                style: const TextStyle(color: Colors.grey, fontSize: 15),
              ),
            ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          if (events.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('Aucun événement pour le moment')),
            ),
          for (final e in events) EventCard(event: e),
        ],
      ),
    );
  }
}
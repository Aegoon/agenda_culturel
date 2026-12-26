import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/event.dart';
import '../providers/event_providers.dart';
import '../theme/category_colors.dart';
import '../utils/short_date.dart';
import '../widgets/black_app_bar.dart';
import '../widgets/cover_image.dart';
import '../theme/app_colors.dart';
import 'booking_screen.dart';
import '../widgets/reminder_tile.dart';

class EventDetailScreen extends ConsumerWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(favoritesProvider).contains(event.id);
    final color = categoryColor(event.categorie);

    return Scaffold(
      appBar: blackAppBar(
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: () =>
                ref.read(favoritesProvider.notifier).toggle(event.id),
          ),
        ],
      ),
                  bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border(
              top: BorderSide(color: Theme.of(context).dividerColor),
            ),
          ),
          child: Row(
            children: [
              Text(
                event.prix == 0
                    ? 'Gratuit'
                    : '${event.prix.toStringAsFixed(0)} MAD',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kAccent,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: kAccent,
                    minimumSize: const Size.fromHeight(50),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingScreen(event: event),
                      ),
                    );
                  },
                  child: const Text(
                    'Réserver',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        children: [
          CoverImage(
            url: event.imageUrl,
            aspectRatio: 1.6,
            radius: 0,
            icon: Icons.theater_comedy,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        formatShortDate(event.date),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: color),
                      ),
                      child: Text(
                        event.categorie.toUpperCase(),
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  event.titre,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 20),
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  text: '${formatShortDate(event.date)} à ${formatTime(event.date)}',
                ),
                _InfoRow(icon: Icons.place_outlined, text: event.lieu),
                if (event.artiste != null)
                  _InfoRow(icon: Icons.person_outline, text: event.artiste!),
                _InfoRow(
                  icon: Icons.sell_outlined,
                  text: event.prix == 0
                      ? 'Gratuit'
                      : '${event.prix.toStringAsFixed(0)} MAD',
                ),
                _InfoRow(
                  icon: Icons.event_seat_outlined,
                  text: '${event.placesDisponibles} places disponibles',
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 16),
                ReminderTile(event: event),
                const Divider(),
                const SizedBox(height: 12),
                const Text(
                  'À propos',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  event.description,
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
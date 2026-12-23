import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/event.dart';
import '../providers/ticket_providers.dart';
import '../theme/app_colors.dart';
import '../utils/short_date.dart';
import '../widgets/black_app_bar.dart';

class BookingScreen extends ConsumerStatefulWidget {
  final Event event;

  const BookingScreen({super.key, required this.event});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  int _quantity = 1;

  Future<void> _confirm() async {
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(ticketsProvider.notifier).reserve(widget.event, _quantity);
    messenger.showSnackBar(
      const SnackBar(content: Text('Réservation confirmée (paiement simulé)')),
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final booked = ref.watch(bookedPlacesProvider(event.id));
    final remaining = event.placesDisponibles - booked;
    final maxQuantity = min(remaining, 10);
    final total = event.prix * _quantity;

    return Scaffold(
      appBar: blackAppBar(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Réserver',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Text(
            event.titre,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            '${formatShortDate(event.date)} à ${formatTime(event.date)}',
            style: const TextStyle(color: Colors.grey, fontSize: 15),
          ),
          Text(
            event.lieu,
            style: const TextStyle(color: Colors.grey, fontSize: 15),
          ),
          const SizedBox(height: 6),
          Text(
            '$remaining places restantes',
            style: const TextStyle(color: kAccent, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 28),
          if (remaining <= 0)
            const Text(
              'Cet événement est complet.',
              style: TextStyle(color: Colors.red, fontSize: 16),
            )
          else ...[
            const Text(
              'Nombre de places',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton.outlined(
                  icon: const Icon(Icons.remove),
                  onPressed:
                      _quantity > 1 ? () => setState(() => _quantity--) : null,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    '$_quantity',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton.outlined(
                  icon: const Icon(Icons.add),
                  onPressed: _quantity < maxQuantity
                      ? () => setState(() => _quantity++)
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              total == 0
                  ? 'Total : Gratuit'
                  : 'Total : ${total.toStringAsFixed(0)} MAD',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: kAccent,
                  shape: const StadiumBorder(),
                ),
                onPressed: _confirm,
                child: const Text(
                  'Confirmer la réservation',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Center(
              child: Text(
                'Paiement simulé : aucun argent n\'est débité.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/event.dart';
import '../providers/ticket_providers.dart';
import '../utils/format.dart';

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
      appBar: AppBar(title: const Text('Réserver')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.titre,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('${formatDateTime(event.date)} • ${event.lieu}'),
            const SizedBox(height: 4),
            Text('$remaining places restantes'),
            const SizedBox(height: 24),
            if (remaining <= 0)
              const Text(
                'Cet événement est complet.',
                style: TextStyle(color: Colors.red),
              )
            else ...[
              const Text('Nombre de places'),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed:
                        _quantity > 1 ? () => setState(() => _quantity--) : null,
                  ),
                  Text('$_quantity',
                      style: Theme.of(context).textTheme.headlineSmall),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _quantity < maxQuantity
                        ? () => setState(() => _quantity++)
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                total == 0 ? 'Total : Gratuit' : 'Total : ${total.toStringAsFixed(0)} MAD',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _confirm,
                  child: const Text('Confirmer la réservation'),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Paiement simulé : aucun argent n\'est débité.',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
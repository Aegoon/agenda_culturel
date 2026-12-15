import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/ticket_providers.dart';
import '../utils/format.dart';

class TicketsScreen extends ConsumerWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickets = ref.watch(ticketsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mes billets')),
      body: tickets.isEmpty
          ? const Center(child: Text('Aucun billet pour le moment'))
          : ListView.builder(
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final t = tickets[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.confirmation_number),
                    title: Text(t.titre),
                    subtitle: Text(
                      '${formatDateTime(t.eventDate)}\n'
                      '${t.lieu}\n'
                      'Réf. TKT-${t.id.substring(t.id.length - 6)}',
                    ),
                    isThreeLine: true,
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${t.quantite} place(s)'),
                        Text(
                          t.total == 0
                              ? 'Gratuit'
                              : '${t.total.toStringAsFixed(0)} MAD',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/ticket_providers.dart';
import '../theme/app_colors.dart';
import '../utils/short_date.dart';
import '../widgets/black_app_bar.dart';
import '../widgets/ticket_qr.dart';

class TicketsScreen extends ConsumerWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickets = ref.watch(ticketsProvider);

    return Scaffold(
      appBar: blackAppBar(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(4, 4, 4, 16),
            child: Text(
              'Mes billets',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
          ),
          if (tickets.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('Aucun billet pour le moment')),
            ),
          for (final t in tickets)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Theme.of(context).dividerColor)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: kAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${formatShortDate(t.eventDate)} • ${formatTime(t.eventDate)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t.titre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(t.lieu, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${t.quantite} place${t.quantite > 1 ? 's' : ''}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        t.total == 0
                            ? 'Gratuit'
                            : '${t.total.toStringAsFixed(0)} MAD',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Réf. TKT-${t.id.substring(t.id.length - 6)}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                                    const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => showTicketQr(
                        context,
                        ticketId: t.id,
                        title: t.titre,
                      ),
                      icon: const Icon(Icons.qr_code),
                      label: const Text('Voir le QR'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
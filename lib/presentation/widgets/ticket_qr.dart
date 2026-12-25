import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Affiche une fenêtre avec le QR code d'un billet.
void showTicketQr(
  BuildContext context, {
  required String ticketId,
  required String title,
}) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: Colors.white,
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black),
      ),
      content: SizedBox(
        width: 240,
        height: 260,
        child: Column(
          children: [
            QrImageView(
              data: ticketId, // le texte codé dans le QR
              size: 220,
              backgroundColor: Colors.white,
            ),
            const SizedBox(height: 8),
            Text(
              ticketId,
              style: const TextStyle(fontSize: 11, color: Colors.black),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Fermer'),
        ),
      ],
    ),
  );
}
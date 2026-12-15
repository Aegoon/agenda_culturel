class Ticket {
  final String id;
  final String eventId;
  final String titre;
  final String lieu;
  final DateTime eventDate;
  final int quantite;
  final double total;
  final DateTime reservedAt;

  const Ticket({
    required this.id,
    required this.eventId,
    required this.titre,
    required this.lieu,
    required this.eventDate,
    required this.quantite,
    required this.total,
    required this.reservedAt,
  });
}
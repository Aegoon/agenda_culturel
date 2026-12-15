String formatDateTime(DateTime d) {
  final heure = d.hour.toString().padLeft(2, '0');
  final minute = d.minute.toString().padLeft(2, '0');
  return '${d.day}/${d.month}/${d.year} à $heure:$minute';
}
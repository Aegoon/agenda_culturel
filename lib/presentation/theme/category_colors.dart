import 'package:material_ui/material_ui.dart';

const _palette = [
  Color(0xFFD62860), // rouge
  Color(0xFF0E8A5F), // vert
  Color(0xFF2F6FDE), // bleu
  Color(0xFF8E44AD), // violet
  Color(0xFFF5A623), // orange
];

Color categoryColor(String category) {
  final key = category.toLowerCase();
  if (key.contains('théâtre') || key.contains('theatre')) return _palette[0];
  if (key.contains('concert')) return _palette[1];
  if (key.contains('jeune')) return _palette[2];
  if (key.contains('danse')) return _palette[3];

  // Autres catégories : une couleur choisie à partir du nom
  final sum = category.codeUnits.fold<int>(0, (a, b) => a + b);
  return _palette[sum % _palette.length];
}
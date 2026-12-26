import 'package:material_ui/material_ui.dart';

class CategoryPill extends StatelessWidget {
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const CategoryPill({
    super.key,
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // En mode sombre, la couleur noire devient blanche
    final base = (color == Colors.black && isDark) ? Colors.white : color;
    // Texte lisible sur une pastille remplie
    final onFill = base == Colors.white ? Colors.black : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? base : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: base, width: 1.5),
        ),
        child: Text(
          label.toUpperCase(),
          style: TextStyle(
            color: selected ? onFill : base,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
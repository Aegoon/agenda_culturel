import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class SearchPill extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  final bool autofocus;

  const SearchPill({
    super.key,
    required this.hint,
    required this.onChanged,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
        final scheme = Theme.of(context).colorScheme;
    return TextField(
      autofocus: autofocus,
      onChanged: onChanged,
      style: TextStyle(color: scheme.onSurface, fontSize: 16),
      cursorColor: kAccent,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
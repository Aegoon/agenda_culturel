import 'package:material_ui/material_ui.dart';

class ThumbImage extends StatelessWidget {
  final String url;
  final double size;
  final IconData icon;

  const ThumbImage({
    super.key,
    required this.url,
    this.size = 80,
    this.icon = Icons.image,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: Colors.grey.shade300,
      child: Icon(icon, color: Colors.grey.shade600),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: size,
        height: size,
        child: url.isEmpty
            ? placeholder
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => placeholder,
              ),
      ),
    );
  }
}
import 'package:material_ui/material_ui.dart';

class CoverImage extends StatelessWidget {
  final String url;
  final double aspectRatio;
  final double radius;
  final IconData icon;

  const CoverImage({
    super.key,
    required this.url,
    this.aspectRatio = 1.3,
    this.radius = 12,
    this.icon = Icons.image,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: Colors.grey.shade300,
      child: Center(child: Icon(icon, size: 40, color: Colors.grey.shade600)),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: AspectRatio(
        aspectRatio: aspectRatio,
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
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/lieu.dart';
import '../providers/directory_providers.dart';
import '../widgets/cover_image.dart';
import '../widgets/thumb_image.dart';
import 'events_list_screen.dart';

const _accent = Color(0xFFD62860);

String _countLabel(int count) =>
    '$count ${count > 1 ? 'événements' : 'événement'}';

void _openLieu(BuildContext context, WidgetRef ref, Lieu lieu) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => EventsListScreen(
        title: lieu.nom,
        subtitle: '${lieu.adresse}\n\n${lieu.description}',
        events: ref.read(eventsOfLieuProvider(lieu.nom)),
      ),
    ),
  );
}

class LieuxTab extends ConsumerWidget {
  const LieuxTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lieuxAsync = ref.watch(lieuxProvider);

    return lieuxAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Impossible de charger les lieux'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ref.invalidate(lieuxProvider),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
      data: (lieux) {
        final top = lieux.take(2).toList();
        final rest = lieux.skip(2).toList();

        return ListView(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Text(
                'Lieux',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
            ),
            if (top.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _LieuGridCard(lieu: top[0])),
                    const SizedBox(width: 16),
                    Expanded(
                      child: top.length > 1
                          ? _LieuGridCard(lieu: top[1])
                          : const SizedBox(),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            for (final lieu in rest) _LieuRow(lieu: lieu),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}

class _LieuGridCard extends ConsumerWidget {
  final Lieu lieu;

  const _LieuGridCard({required this.lieu});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(eventsOfLieuProvider(lieu.nom)).length;

    return InkWell(
      onTap: () => _openLieu(context, ref, lieu),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CoverImage(url: lieu.imageUrl, icon: Icons.place),
          const SizedBox(height: 8),
          Text(
            lieu.nom,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(_countLabel(count), style: const TextStyle(color: _accent)),
        ],
      ),
    );
  }
}

class _LieuRow extends ConsumerWidget {
  final Lieu lieu;

  const _LieuRow({required this.lieu});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(eventsOfLieuProvider(lieu.nom)).length;

    return Column(
      children: [
        InkWell(
          onTap: () => _openLieu(context, ref, lieu),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                ThumbImage(url: lieu.imageUrl, size: 96, icon: Icons.place),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lieu.nom,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lieu.ville,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _countLabel(count),
                        style: const TextStyle(color: _accent),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}
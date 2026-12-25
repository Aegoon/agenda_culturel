import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/event_providers.dart';
import '../theme/category_colors.dart';
import '../widgets/category_pill.dart';
import '../widgets/event_card.dart';
import '../widgets/search_pill.dart';

class EventsTab extends ConsumerStatefulWidget {
  const EventsTab({super.key});

  @override
  ConsumerState<EventsTab> createState() => _EventsTabState();
}

class _EventsTabState extends ConsumerState<EventsTab> {
  bool _showSearch = false;

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(filteredEventsProvider);
    final categories = ref.watch(categoriesProvider);
    final selected = ref.watch(selectedCategoryProvider);

    return Column(
      children: [
        const SizedBox(height: 16),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CategoryPill(
                  label: 'Tous',
                  color: Colors.black,
                  selected: selected == null,
                  onTap: () =>
                      ref.read(selectedCategoryProvider.notifier).set(null),
                ),
              ),
              for (final c in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CategoryPill(
                    label: c,
                    color: categoryColor(c),
                    selected: selected == c,
                    onTap: () =>
                        ref.read(selectedCategoryProvider.notifier).set(c),
                  ),
                ),
            ],
          ),
        ),
                const SizedBox(height: 8),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CategoryPill(
                  label: 'Gratuit',
                  color: Colors.black,
                  selected: ref.watch(freeOnlyProvider),
                  onTap: () => ref.read(freeOnlyProvider.notifier).toggle(),
                ),
              ),
              for (final p in Period.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CategoryPill(
                    label: p.label,
                    color: Colors.black,
                    selected: ref.watch(periodProvider) == p,
                    onTap: () => ref.read(periodProvider.notifier).set(p),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Prochains événements',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFEDEDF0),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(_showSearch ? Icons.close : Icons.tune),
                  onPressed: () {
                    setState(() => _showSearch = !_showSearch);
                    if (!_showSearch) {
                      ref.read(searchQueryProvider.notifier).set('');
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        if (_showSearch)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: SearchPill(
              hint: 'Rechercher un événement',
              autofocus: true,
              onChanged: (value) =>
                  ref.read(searchQueryProvider.notifier).set(value),
            ),
          ),
        Expanded(
          child: eventsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Impossible de charger les événements'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(eventsProvider),
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
            data: (events) {
              if (events.isEmpty) {
                return const Center(child: Text('Aucun événement trouvé'));
              }
              return ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) =>
                    EventCard(event: events[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
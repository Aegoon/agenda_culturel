import 'package:flutter/material.dart';
import 'artistes_tab.dart';
import 'events_tab.dart';
import 'favorites_screen.dart';
import 'lieux_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Agenda culturel'),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite),
              tooltip: 'Mes favoris',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FavoritesScreen(),
                  ),
                );
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Événements'),
              Tab(text: 'Lieux'),
              Tab(text: 'Artistes'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            EventsTab(),
            LieuxTab(),
            ArtistesTab(),
          ],
        ),
      ),
    );
  }
}
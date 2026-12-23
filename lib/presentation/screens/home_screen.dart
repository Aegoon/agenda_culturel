import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'artistes_tab.dart';
import 'events_tab.dart';
import 'favorites_screen.dart';
import 'lieux_tab.dart';
import 'tickets_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const grey = Color(0xFF3A3A3A);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.black,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          automaticallyImplyLeading: false,
          toolbarHeight: 72,
          titleSpacing: 16,
          title: Row(
            children: [
              // Remplace cette icône par ton propre logo
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.theater_comedy, color: Colors.black),
              ),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FavoritesScreen(),
                    ),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: grey,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Favoris',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.favorite_border,
                          size: 20, color: Colors.white),
                    ],
                    
                  ),
                ),
              ),
              const SizedBox(width: 12),
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TicketsScreen(),
                    ),
                  );
                },
                child: const CircleAvatar(
                  radius: 24,
                  backgroundColor: grey,
                  child: Icon(
                    Icons.confirmation_number_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            indicatorColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            unselectedLabelStyle:
                TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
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
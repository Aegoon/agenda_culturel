import 'package:flutter/material.dart';
import 'data/event_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final events = await EventRepository().fetchEvents();
  for (final e in events) {
    print('${e.titre} - ${e.date} - ${e.prix} MAD');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Test : regarde la console !')),
      ),
    );
  }
}
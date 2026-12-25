# Culture 

Application mobile Flutter qui présente les événements culturels d'une ville :
concerts, expositions, théâtre, etc. Projet individuel du cours de développement
mobile.

Dépôt : https://github.com/Aegoon/agenda_culturel

## Fonctionnalités
- Liste des événements avec recherche et filtre par catégorie
- Filtre « Gratuit » dans la barre du haut
- Détail d'un événement
- Onglets Lieux et Artistes avec leurs événements
- Favoris, conservés après la fermeture de l'application
- Billetterie simulée (réservation, total, « Mes billets »), sans paiement réel
- QR code sur chaque billet
- Rappels par notification avant un événement (Android)
- Thème clair et sombre, selon le réglage du téléphone

## Technologies
- Flutter et Dart 3 (cible : Android)
- `http` : chargement des données JSON
- `shared_preferences` : favoris, billets et rappels enregistrés sur l'appareil
- `flutter_riverpod` : gestion d'état
- `flutter_local_notifications` et `timezone` : rappels
- `qr_flutter` : QR code des billets
- `material_ui` : composants Material

## Architecture
```
lib/
  domain/        entités (Event, Lieu, Artiste, Ticket)
  data/          modèles JSON, repositories, service de notifications
  presentation/  providers (état), écrans, widgets, thème
```

## Gestion d'état
Le projet utilise **Riverpod** partout. Les données (événements, favoris,
billets, rappels, filtres) sont gardées dans des providers séparés des écrans.
Chaque écran lit seulement ce dont il a besoin et se redessine quand la donnée
change. Les `FutureProvider` gèrent aussi les trois états d'un chargement
réseau : en cours, réussi, erreur.

## Données
Les événements, lieux et artistes sont lus avec `http` depuis des fichiers JSON
du dossier `data/` du dépôt (`events.json`, `lieux.json`, `artistes.json`).
Les données sont fictives. Une connexion Internet est nécessaire, et le dépôt
doit être public pour que les fichiers soient accessibles.

## Lancer le projet
```bash
flutter pub get
flutter run
```
Tests : `flutter test`

## Limites
- La billetterie est simulée : les places restantes sont calculées sur
  l'appareil et aucun serveur n'est utilisé. Le QR code contient seulement
  l'identifiant du billet, sans vérification à l'entrée.
- Les rappels fonctionnent seulement sur Android.
- L'application est disponible en français uniquement.

## Auteur
Projet réalisé seul par ELOUALI Ismail.
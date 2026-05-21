# Movie Explorer 🎬

Application Flutter de recherche de films via l'API OMDb.

## Prérequis

- Flutter SDK ≥ 3.0.0
- Une clé API OMDb gratuite : https://www.omdbapi.com/apikey.aspx

## Installation

1. **Cloner / ouvrir le projet**

2. **Configurer la clé API**

   Ouvrez le fichier `.env` à la racine du projet et remplacez `YOUR_API_KEY_HERE` par votre vraie clé :
   ```
   OMDB_API_KEY=abc12345
   ```

3. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## Architecture

```
lib/
├── main.dart                 # Point d'entrée, configuration des providers et thèmes
├── models/
│   ├── movie.dart            # Modèle pour les résultats de recherche
│   └── movie_detail.dart     # Modèle pour les détails d'un film
├── services/
│   ├── omdb_service.dart     # Appels API OMDb via Dio
│   └── favorites_service.dart # Persistance locale (SharedPreferences)
├── providers/
│   ├── movie_provider.dart   # Gestion d'état principale (recherche, détails, favoris)
│   └── theme_provider.dart   # Gestion du mode sombre
├── screens/
│   ├── home_screen.dart      # Navigation bottom bar
│   ├── search_screen.dart    # Écran de recherche
│   ├── detail_screen.dart    # Détail d'un film
│   └── favorites_screen.dart # Liste des favoris
└── widgets/
    └── movie_card.dart       # Carte film réutilisable
```

## Fonctionnalités

### Obligatoires
- ✅ Recherche de films (titre, année, affiche)
- ✅ Affichage des détails (description, acteurs, note IMDb)
- ✅ Gestion des favoris (ajout/suppression/liste)
- ✅ Icône ⭐ sur chaque film avec état visuel
- ✅ Favoris partagés entre les écrans
- ✅ Gestion d'état via **Provider** (sans duplication)
- ✅ États UI : loading, erreur, liste vide
- ✅ Architecture séparée (services / modèles / UI)

### Bonus
- ✅ **Persistance locale** via `shared_preferences`
- ✅ **Debounce** natif Dart (500ms via `Timer`)
- ✅ **Mode sombre** avec persistance
- ✅ **Animations** (fade, scale sur les étoiles, AnimatedSwitcher)

## Dépendances

| Package | Usage |
|---|---|
| `flutter_dotenv` | Chargement sécurisé de la clé API |
| `dio` | Appels HTTP |
| `provider` | Gestion d'état |
| `shared_preferences` | Persistance favoris + thème |
| `cached_network_image` | Cache des affiches |
| `shimmer` | (disponible pour amélioration) |

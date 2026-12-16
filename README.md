# Bookly App

A Flutter app for browsing and discovering free e-books, powered by the Google Books API. Built with MVVM architecture and Bloc state management.

## Features

- Splash screen with sliding text animation
- Featured books horizontal carousel
- Newest books list (free programming e-books, ordered by newest)
- Book details view with rating, publisher info and actions
- Similar books suggestions on the details screen
- Book search with live results
- Shimmer loading placeholders and graceful error states

## Screenshots

| Splash | Home (loading) | Home | Details (loading) |
|:-:|:-:|:-:|:-:|
| <img src="assets/screenshots/01_splash.jpg" width="200" alt="Splash"> | <img src="assets/screenshots/02_home_loading.jpg" width="200" alt="Home (loading)"> | <img src="assets/screenshots/03_home.jpg" width="200" alt="Home"> | <img src="assets/screenshots/04_details_loading.jpg" width="200" alt="Details (loading)"> |

| Details | Search (empty) | Search (loading) | Search results |
|:-:|:-:|:-:|:-:|
| <img src="assets/screenshots/05_details.jpg" width="200" alt="Details"> | <img src="assets/screenshots/06_search_empty.jpg" width="200" alt="Search (empty)"> | <img src="assets/screenshots/07_search_loading.jpg" width="200" alt="Search (loading)"> | <img src="assets/screenshots/08_search_results.jpg" width="200" alt="Search results"> |

## Tech Stack

- **State management:** flutter_bloc / bloc (Cubits)
- **Networking:** dio + dartz (functional error handling with `Either`)
- **Dependency injection:** get_it
- **Navigation:** go_router
- **UI:** cached_network_image, google_fonts, shimmer, custom GT Sectra Fine font
- **Architecture:** MVVM, feature-first structure (data / presentation / view_model per feature)

## Project Structure

```
lib/
├── constant.dart
├── core/
│   ├── errors/        # Failure types
│   ├── utils/         # ApiService, app router, service locator, styles, assets
│   └── widgets/       # Shared widgets (shimmers, loaders, errors)
└── Features/
    ├── Splash/
    ├── Home/          # Featured + newest books, details view
    └── search/
```

## Getting Started

1. Install Flutter (SDK ^3.13.2).
2. Clone the repo and fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run:
   ```bash
   flutter run
   ```

The Google Books API volume search used by the app does not require an API key.

## Future Work

This app is under active development, and the remaining features can be completed in the future. Planned next steps:

- Book preview and reading links
- More categories and subjects beyond programming
- Pagination for search and newest lists
- Favorites / reading list with local persistence

# 🎬 Clean Video Player

![Flutter CI](https://github.com/bilalahmad8739/flutter-clean-video-player/actions/workflows/flutter_ci.yml/badge.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Clean-success)
![State](https://img.shields.io/badge/State-Bloc-blueviolet)

A Flutter video player built with **Clean Architecture**, **Bloc** and **dependency injection**.
Every layer is separated and tested, so the data source (sample catalog today, a real API tomorrow)
can be swapped without touching the UI.

---

## ✨ Features

- 📺 Video list with thumbnails, durations and pull-to-refresh
- ▶️ Custom player controls: play/pause, ±10s seek, scrubbing progress bar
- ⚡ Playback speed: 0.5x to 2x
- 🖥️ Fullscreen landscape mode with immersive system UI
- ❤️ Favorites saved on the device, with a "favorites only" filter
- 🌗 Light and dark theme (Material 3)
- ⚠️ Loading, empty and error states with retry
- ✅ Unit and bloc tests, run on every push with GitHub Actions

## 🏗️ Architecture

```mermaid
flowchart LR
    subgraph Presentation
        UI[Pages & Widgets] --> BLOC[VideoListBloc]
    end
    subgraph Domain
        BLOC --> UC[Use cases<br/>GetVideos · ToggleFavorite]
        UC --> REPO[VideoRepository<br/>abstract]
    end
    subgraph Data
        IMPL[VideoRepositoryImpl] -.implements.-> REPO
        IMPL --> REMOTE[Remote data source<br/>video catalog]
        IMPL --> LOCAL[Local data source<br/>SharedPreferences]
    end
```

| Layer | Knows about | Responsibility |
|---|---|---|
| **Domain** | Nothing outside itself | Entities, repository contracts, use cases (pure Dart) |
| **Data** | Domain | Models, JSON, data sources, turns exceptions into `Failure`s |
| **Presentation** | Domain | Bloc state management, pages and widgets |

Errors flow as `Either<Failure, T>` (dartz), so the UI never sees raw exceptions.

## 📁 Folder structure

```
lib/
├── core/
│   ├── di/injection.dart          # get_it service locator
│   ├── error/                     # Failures & exceptions
│   └── usecase/usecase.dart       # Base UseCase<Type, Params>
├── features/videos/
│   ├── domain/
│   │   ├── entities/video.dart
│   │   ├── repositories/video_repository.dart
│   │   └── usecases/              # get_videos, toggle_favorite
│   ├── data/
│   │   ├── models/video_model.dart
│   │   ├── datasources/           # remote + local
│   │   └── repositories/video_repository_impl.dart
│   └── presentation/
│       ├── bloc/                  # events, states, bloc
│       ├── pages/                 # video list, player
│       └── widgets/               # video card, player controls
└── main.dart
test/                              # mirrors lib/
```

## 🛠️ Tech stack

`flutter_bloc` · `equatable` · `dartz` · `get_it` · `video_player` · `shared_preferences` · `bloc_test` · `mocktail`

## 🚀 Getting started

```bash
git clone https://github.com/bilalahmad8739/flutter-clean-video-player.git
cd flutter-clean-video-player

# Generate the platform folders (android, ios, web...)
flutter create . --platforms=android,ios,web

flutter pub get
flutter run
```

> **Android release builds:** add `<uses-permission android:name="android.permission.INTERNET"/>`
> to `android/app/src/main/AndroidManifest.xml` so videos can stream.

## 🧪 Tests

```bash
flutter test
```

Covers the use case, the repository (success, server failure, cache failure) and the bloc
(loading, success, failure, favorites, filter).

## 📸 Screenshots

| Video list | Player | Fullscreen |
|---|---|---|
| _coming soon_ | _coming soon_ | _coming soon_ |

## 🗺️ Roadmap

- [ ] Real REST API data source with `dio`
- [ ] Offline downloads
- [ ] Picture-in-picture
- [ ] Watch history and resume position

## 👤 Author

**Bilal Ahmad** · Software Engineer · Full-stack Flutter Developer
[GitHub](https://github.com/bilalahmad8739) · [LinkedIn](https://www.linkedin.com/in/bilal-ahmad8739/) · bilalahmad8739@gmail.com

Sample videos © Blender Foundation (Creative Commons), served from Google's public test bucket.

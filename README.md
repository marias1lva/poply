# Poply ✦

A mobile app for pop culture lovers. Explore trending Movies, Series, Books, and Music all in one place — with a bold, colorful interface and a neo-brutalist design system.

Built with Flutter as a learning project, focused on REST API consumption, state management, and beautiful UI.

## Features

- 🎬 **Movies & Series** — trending content powered by TMDB API
- 📚 **Books** — discover titles via Google Books API
- 🎵 **Music** — top tracks and artists via Spotify Web API
- 🔍 **Search** — find anything across all categories
- ❤️ **Favorites** — save items locally on your device
- 🌙 **Dark mode** — full light and dark theme support

## Tech Stack

- [Flutter](https://flutter.dev/) & Dart
- [TMDB API](https://www.themoviedb.org/documentation/api)
- [Google Books API](https://developers.google.com/books)
- [Spotify Web API](https://developer.spotify.com/documentation/web-api)

## Design System

Neo-brutalist style with a collector's-notebook feel ("Paper & Ink" palette): cream paper, indigo ink instead of pure black, sticker-like colors, bold Syne typography, solid borders and offset shadows. All colors live in `lib/core/theme/app_colors.dart`.

| Token | Light | Dark |
|---|---|---|
| Background | `#FBF5E9` | `#16132B` |
| Card | `#F2E8D2` | `#252140` |
| Text | `#1F1B3A` | `#FBF5E9` |
| Border | `#1F1B3A` | `#0A0816` |
| Shadow | `#1F1B3A` | `#FF6A3D` |
| Primary | `#FF6A3D` | `#FF6A3D` |
| Accent | `#FFC83D` | `#FFC83D` |
| Movies · Series · Books · Music | `#FFC6AE` · `#C3CBFF` · `#CDE5B0` · `#E3CCFF` | same |

## Status

🚧 In development — building from scratch as a Flutter learning journey.

## Getting Started

```bash
git clone https://github.com/your-username/poply.git
cd poply
flutter pub get
flutter run
```

## License

MIT

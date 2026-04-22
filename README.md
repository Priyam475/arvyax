# ArvyaX 🌌

ArvyaX is an immersive journaling and ambience application designed to provide a serene space for reflection and focus. Combining high-quality ambient sounds with a minimalist journaling experience, ArvyaX helps users find their calm in a busy world.

## ✨ Features

- **Immersive Ambiences**: A curated collection of ambient environments with beautiful visuals and high-quality audio.
- **Search & Discover**: Easily find ambiences that match your mood using the search bar and category filters (e.g., Focus, Relax, Nature).
- **Seamless Playback**: An integrated mini-player allows you to control your audio experience while browsing other features.
- **Mindful Journaling**: Record your reflections, thoughts, and moods during or after your sessions.
- **Journal History**: Revisit your past entries in a beautifully organized history view.
- **Glassmorphism Design**: A modern, dark-themed UI featuring glassmorphism effects for a premium and immersive feel.
- **Offline First**: All your data is stored securely and locally on your device.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [Riverpod](https://riverpod.dev/) for robust and reactive state handling.
- **Local Database**: [Hive](https://docs.hivedb.dev/) for fast and efficient local storage.
- **Audio Playback**: [just_audio](https://pub.dev/packages/just_audio) for high-performance audio streaming and control.
- **UI Components**: [Glassmorphism](https://pub.dev/packages/glassmorphism) for sleek visual effects.
- **Data Handling**: `json_serializable` & `json_annotation` for seamless data modeling.

## 📂 Project Structure

```text
lib/
├── core/           # App-wide themes, constants, and utilities
├── data/           # Repositories and data source implementations
├── domain/         # Entities and data models (JournalEntry, Ambience)
├── features/       # Feature-driven UI and logic (Home, Journal, Ambience)
│   ├── ambience/   # Ambience details and playback logic
│   ├── home/       # Main navigation and discovery
│   └── journal/    # Journaling and history management
└── main.dart       # Application entry point & initialization
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/arvyax.git
   cd arvyax
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate required files (Hive adapters/JSON models):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

## 📝 License

This project is private and for personal use only.

---
*Built with ❤️ using Flutter*

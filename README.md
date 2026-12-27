# Mohamed Adel Abdelelaty — Flutter Web Portfolio 💙

A clean, modular, bilingual (**English / العربية**) developer portfolio built with **Flutter Web & Dart** for **Mohamed Adel Abdelelaty (Junior Flutter Developer)**.

## Architecture & Highlights
- **100% Flutter Web (`lib/`):**
  - `lib/core/theme/` — Custom Material 3 Dark & Light themes with `ThemeExtension<PortfolioPalette>`.
  - `lib/models/` & `lib/data/` — Strongly-typed immutable models & `PortfolioRepository`.
  - `lib/providers/` — Reactive `PortfolioController` (`Provider` / `ChangeNotifier`) managing `ThemeMode`, `Locale('en')` / `Locale('ar')` (`LTR` / `RTL`), project category filters, and active phone screen indices.
  - `lib/presentation/` — Modular responsive sections & interactive `PhoneMockupWidget` with `AnimatedSwitcher` and full-screen `InteractiveViewer` zoom dialogs.
- **6 Featured Flutter Projects + 2 Open-Source Mini-Apps:** Real screenshots of **Shopora – E-Commerce App**, **Evently**, **News Reader App**, **Movies Catalog App**, **Islami – Quran App**, and **Spaace 3D**.
- **Verified Credentials:** Route Academy Top Achiever Certificate preview + Google Drive verification link + downloadable FlowCV Resume PDF.

## Run Locally (Development)
```bash
flutter pub get
flutter run -d chrome
```

## Build Production Web Bundle (for GitHub Pages / Vercel / Firebase Hosting)
```bash
flutter build web --release
```
For GitHub Pages at `https://mohamedadel289.github.io/`:
Push the contents of `build/web` to your `mohamedadel289.github.io` repository!

<p align="center">
  <img src="https://github.com/user-attachments/assets/a9013af3-722b-4c03-9a95-b849ee2196a5" width="120" alt="Top Story app icon">
</p>

<h1 align="center">Top Story</h1>

<p align="center">
  A bilingual (English + हिन्दी) iOS news app built with SwiftUI. It shows live India and world headlines from the GNews API, with smooth custom animations, offline bookmarks, and debounced search.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-6-orange?logo=swift" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-iOS%2026-blue?logo=apple" alt="SwiftUI">
  <img src="https://img.shields.io/badge/Languages-English%20%7C%20Hindi-red" alt="Languages">
</p>

<!-- Add a GIF of the app here -->
<!-- ![Demo](Screenshots/demo.gif) -->

## ✨ Features

- **India and World headlines** with a sliding region picker
- **Categories:** Business, Technology, Entertainment, Sports, Science, Health
- **Bilingual:** the app UI and the news can each be English or Hindi
- **Search** with a 0.5s debounce, so it makes fewer API calls
- **Bookmarks** saved on the device with SwiftData
- **Infinite scroll** pagination
- **Zoom transition** from a card to the article screen
- **Animated splash screen** and full **dark mode** support
- **In-app Safari** and a native share sheet

## 📱 Screenshots

<p align="center">
  <img src="https://github.com/user-attachments/assets/584eb07f-875f-492b-986e-71c9b7a92c96" width="230" alt="Home">
  &nbsp;
  <img src="https://github.com/user-attachments/assets/26956c53-0386-40b6-b8de-cec0d95f3694" width="230" alt="Article">
  &nbsp;
  <img src="https://github.com/user-attachments/assets/07f64253-8584-4ca2-8441-e82238df6254" width="230" alt="Hindi">
</p>

<p align="center">
  <b>Home</b> &nbsp;•&nbsp; <b>Article</b> &nbsp;•&nbsp; <b>हिन्दी</b>
</p>

## 🛠️ Tech stack

| Area | Used |
|---|---|
| UI | SwiftUI |
| Architecture | MVVM with `@Observable` |
| Networking | `URLSession`, `async/await`, `Codable` |
| Storage | SwiftData (bookmarks), `UserDefaults` (settings) |
| Localization | String Catalog (`.xcstrings`) |
| Animations | `matchedGeometryEffect`, `scrollTransition`, `symbolEffect`, zoom navigation transition, custom shimmer and stagger modifiers |
| API | [GNews](https://gnews.io) |

## 📂 Project structure

```
News App With API/
├── App/            App entry point and splash
├── Models/         Article, NewsRegion, NewsCategory, NewsLanguage, BookmarkedArticle
├── Services/       NewsService (API calls)
├── ViewModels/     NewsViewModel, SearchViewModel
├── Views/
│   ├── Components/ HeroCard, ArticleRow, CategoryChip, RegionPicker, ...
│   └── Modifiers/  Shimmer, StaggeredAppear
├── Utilities/      Constants
└── Localizable.xcstrings
```

## 🚀 Getting started

1. Clone the repo:
   ```bash
   git clone https://github.com/MsachitXD/News-App-With-API.git
   ```
2. Get a free API key at [gnews.io](https://gnews.io).
3. Inside the `News App With API` folder (next to `Assets.xcassets`), create a file named `Secrets.xcconfig` with this line:
   ```
   GNEWS_API_KEY = your_key_here
   ```
4. Open `News App With API.xcodeproj` in Xcode and run.

> `Secrets.xcconfig` is listed in `.gitignore`, so your key is never committed.

## 🔐 API key handling

The key lives in `Secrets.xcconfig`, which git ignores. Xcode passes it into the app's Info.plist at build time, and `Constants.swift` reads it from `Bundle.main`. This keeps the key out of the repo. For a production app, the next step would be a small backend that calls GNews, so the key never ships inside the app.

## 🧠 What I learned

- Building a clean MVVM app with `async/await` and proper loading, error, and empty states
- Cancelling and debouncing work with `.task(id:)`
- Persisting data with SwiftData
- Localizing an app with String Catalogs
- Designing custom animations that feel smooth and native

## 👤 Author

**Sachit Mittal**: iOS Developer
GitHub: [@MsachitXD](https://github.com/MsachitXD)

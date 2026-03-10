# News Feed — Flutter Take-Home Assignment

A production-grade Flutter news application demonstrating clean architecture,
Riverpod state management, and thoughtful engineering decisions.

---

## Quick Start

### 1. Get an API key

Sign up for a **free** GNews API key at [gnews.io](https://gnews.io) (free tier: 10 requests/day).

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

Pass your API key via `--dart-define`:

```bash
flutter run --dart-define=GNEWS_API_KEY=your_key_here
```

> **Without a key** the app launches but network calls will fail.  
> The app gracefully falls back to any locally cached articles.

---

## Running Tests

```bash
flutter test
```

---

## Architecture Overview

```
lib/
├── app/                       # App shell (MaterialApp, GoRouter, theme)
│   ├── app.dart
│   ├── router.dart
│   └── theme/app_theme.dart
│
├── core/                      # Shared infrastructure — no feature knowledge
│   ├── constants/             # API base URL, limits
│   ├── errors/                # Sealed AppException hierarchy
│   ├── extensions/            # DateTime formatting helpers
│   ├── network/               # Dio client factory
│   └── widgets/               # AsyncValueWidget, ErrorStateWidget, EmptyStateWidget
│
└── features/
    ├── news/                  # News feed feature
    │   ├── data/
    │   │   ├── datasources/   # NewsRemoteDatasource (Dio), NewsLocalDatasource (Hive)
    │   │   ├── dto/           # ArticleDto, GNewsResponseDto — raw API shapes
    │   │   └── repositories/  # NewsRepositoryImpl (remote-first, cache-fallback)
    │   ├── domain/
    │   │   ├── entities/      # Article, NewsEndpoint — pure Dart, no framework deps
    │   │   └── repositories/  # NewsRepository interface
    │   ├── application/
    │   │   ├── controllers/   # ArticlesController (AsyncNotifier<NewsState>)
    │   │   ├── providers/     # All news-related providers
    │   │   └── state/         # NewsState (articles list + currentIndex)
    │   └── presentation/
    │       ├── screens/       # NewsScreen
    │       └── widgets/       # ArticleCard, EndpointSelector, ArticleNavigationBar
    │
    └── saved_articles/        # Bookmarking feature
        ├── data/
        │   ├── datasources/   # SavedArticlesLocalDatasource (Hive)
        │   └── repositories/  # SavedArticlesRepositoryImpl
        ├── domain/
        │   └── repositories/  # SavedArticlesRepository interface
        ├── application/
        │   ├── controllers/   # SavedArticlesController (Notifier<List<Article>>)
        │   └── providers/     # Saved articles + isArticleSaved(id) family
        └── presentation/
            ├── screens/       # SavedArticlesScreen
            └── widgets/       # SavedArticleTile

test/
├── helpers/                   # TestArticle factory
└── features/
    ├── news/
    │   ├── data/dto/          # DTO mapping unit tests
    │   ├── data/repositories/ # Repository fallback-to-cache tests
    │   ├── application/       # ArticlesController + NewsState unit tests
    │   └── presentation/      # NewsScreen widget tests
    └── saved_articles/
        ├── application/       # SavedArticlesController unit tests
        └── presentation/      # SavedArticlesScreen widget tests
```

---

## Key Engineering Decisions

### State Management — `AsyncNotifier<NewsState>`

The articles controller uses `AsyncNotifier<NewsState>` rather than a plain `StateNotifier`.

- **Why `AsyncNotifier`**: the initial data load is async (network + cache), but prev/next navigation is instant (just an index mutation). `AsyncNotifier` provides the async shell while keeping navigation changes synchronous — no loading spinner between pages.
- **`NewsState` combines articles + index**: changing the endpoint re-triggers `build()` automatically (Riverpod watches `selectedEndpointProvider`) and resets the index to 0 atomically.
- **`Notifier<List<Article>>`** for saved articles: the Hive box is pre-opened at startup, so the initial `build()` is synchronous — no `AsyncNotifier` needed.

### Persistence — Hive

| Concern | Storage | Reasoning |
|---|---|---|
| Fetched article cache | `Hive.box('news_cache')` | Fast read/write; keyed by endpoint name |
| Saved articles | `Hive.box('saved_articles')` | Same simplicity; keyed by article ID (URL) |

Both boxes use JSON-encoded strings — no type-adapter code-gen required.
`drift` would be justified if the dataset were large or relational. For this use case, Hive is the pragmatic choice.

### Error Handling — Sealed `AppException`

```
AppException (sealed)
├── NetworkException      — no internet / timeout
├── RateLimitException    — 429 / GNews quota message
├── ApiException          — other non-2xx or body error
├── ParseException        — malformed JSON
└── CacheException        — Hive read/write failure
```

The `switch` expression on `AppException` subtypes in `ErrorStateWidget` ensures every case is handled at compile time.

### Cache Fallback Strategy

```
Remote API ──success──► update cache ──► return articles
           ──RateLimit/Network──► try cache ──► return cached  (if non-empty)
                                            ──► rethrow error  (if empty)
```

### Article Identity

The article URL is used as the unique ID. GNews does not provide stable IDs, and URLs are unique per article. This drives the `isArticleSaved` family provider and Hive storage keys.

### API Design

The 8 endpoints map to GNews `topic` query params:

| Endpoint | `topic` param |
|---|---|
| LATEST | _(no topic — general top headlines)_ |
| WORLD | `world` |
| NATION | `nation` |
| BUSINESS | `business` |
| TECHNOLOGY | `technology` |
| ENTERTAINMENT | `entertainment` |
| SPORTS | `sports` |
| SCIENCE | `science` |

---

## Packages Used

| Package | Purpose |
|---|---|
| `flutter_riverpod` | State management |
| `go_router` | Declarative navigation |
| `dio` | HTTP client with interceptors |
<!-- | `hive_flutter` | Local persistence (cache + saved articles) | -->
| `cached_network_image` | Image caching with loading/error states |
| `url_launcher` | Open articles in native browser |
| `intl` | Date/time formatting |
| `mocktail` | Test mocking |

---

## Potential Improvements (Given More Time)

- **Pagination**: load more articles on "Next" when index approaches the end of the current page.
- **Search**: add a search bar using the GNews `/search` endpoint.
- **Notifications**: push notifications for breaking news using Firebase.
- **Offline indicator**: app-level connectivity banner using `connectivity_plus`.
- **Shared article**: deep-link support via `go_router` so shared URLs open the correct article.
- **Dark mode toggle**: manual override in settings instead of relying on system theme.
- **Analytics**: integrate Firebase Analytics to track endpoint usage and article opens.

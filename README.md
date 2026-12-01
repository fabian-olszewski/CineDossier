# CineDossier

[![iOS CI](https://github.com/fabian-olszewski/CineDossier/actions/workflows/ios.yml/badge.svg?branch=main)](https://github.com/fabian-olszewski/CineDossier/actions/workflows/ios.yml)

A movie browser for iOS (tvOS coming) built on the TMDB API. A portfolio project
focused on Clean Architecture, Swift Concurrency, SwiftUI, SwiftData and testing.

<!-- TODO: screenshots / player GIF -->

## Features

- **Home** – trending movies and genres
- **Search** – debounced search with cancellation via `.task(id:)`
- **Details** – hero layout, play and watchlist actions
- **Custom HLS player** – custom controls (no `AVPlayerViewController`), scrubbing,
  auto-hiding controls, landscape support and binge watching with an "Up next" overlay
- **Watchlist** – persisted locally with SwiftData

## Highlights

- [`AVPlayerEngine`](CineDossier/CineDossier/Core/Services/Player/AVPlayerEngine.swift) –
  wraps `AVPlayer` KVO and notifications into a single `AsyncStream` of events
- [`PlayerViewModel`](CineDossier/CineDossier/Presentation/Player/PlayerViewModel.swift) –
  playback, scrubbing, auto-hide and up-next logic, fully unit tested against a mock engine
- [`LocalWatchlistRepository`](CineDossier/CineDossier/Data/Repositories/LocalWatchlistRepository.swift) –
  SwiftData hidden behind a domain repository protocol

## Architecture

<!-- TODO: layers diagram and short description -->
Core / Data / Domain / Presentation, MVVM in the presentation layer.

## Getting started

Requirements: Xcode TODO, iOS TODO+.

1. Get a TMDB API Read Access Token at https://www.themoviedb.org/settings/api
2. Create `CineDossier/CineDossier/Secrets.swift` (it is git-ignored):

   ```swift
   enum Secrets {
       static let tmdbReadAccessToken = "YOUR_TOKEN"
   }
   ```

3. Open `CineDossier/CineDossier.xcodeproj` and run.

## Tests

Unit tests cover view models (player, details, search, watchlist), DTO mapping and
the SwiftData repository (in-memory container). They run on every push via GitHub Actions.

## Acknowledgements

This product uses the TMDB API but is not endorsed or certified by TMDB.
Test HLS streams courtesy of Apple and Mux.

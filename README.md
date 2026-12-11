# SocialFeed-iOS

A modern, high-performance iOS social feed application built with a **hybrid UIKit and SwiftUI architecture** and **Swift Concurrency**. Designed to showcase smooth scrolling on large feeds, optimistic UI interactions, actor-isolated image caching, and testable offline-first networking.

---

## Key Features

- **Hybrid UIKit + SwiftUI Feed:** Combines `UICollectionView`, Compositional Layout, and Diffable Data Source with declarative SwiftUI cells via `UIHostingConfiguration` for 60/120fps scrolling performance.
- **Cursor-Based Pagination:** Smoothly loads large feed datasets with prefetching and clean loading/error state handling.
- **Optimistic UI Updates:** Instant visual feedback for likes and comments with automatic rollback if a network request fails.
- **Actor-Isolated Image Caching:** Custom `actor`-based image loader with in-flight request deduplication and automatic task cancellation on cell reuse to eliminate image flicker and redundant network calls.
- **Offline Persistence & Protocol-Driven Networking:** Decoupled `URLSession` (`async`/`await`) API layer paired with local persistence for deterministic offline fallback.
- **Automated Unit Testing:** Covered by unit tests built with **XCTest** and **Swift Testing**.

---

## Tech Stack

- **Language:** Swift (Swift Concurrency: `async`/`await`, `Task`, `Actor`)
- **UI Frameworks:** UIKit (`UICollectionView`, Compositional Layout, Diffable Data Source, `UIHostingConfiguration`) & SwiftUI
- **Architecture:** MVVM with Protocol-Oriented Dependency Injection
- **Networking & Persistence:** `URLSession`, Local Persistence / Caching
- **Testing:** XCTest, Swift Testing

---

## Architecture Overview

```text
├── App/                 # App lifecycle & dependency container
├── Features/
│   └── Feed/            # CollectionView feed controller, SwiftUI cell views & ViewModels
├── Networking/          # Protocol-driven async/await API client & endpoints
├── ImageCache/          # Actor-isolated memory/disk image cache & request deduplicator
├── Persistence/         # Local cache & offline fallback layer
└── Tests/               # Unit tests (XCTest & Swift Testing)
```

---

## Getting Started

### Requirements
- Xcode 16.0+
- iOS 17.0+

### Run Locally
1. Clone the repository:
   ```bash
   git clone https://github.com/RebeccaCurties/SocialFeed-iOS.git
   ```
2. Open `SocialFeed.xcodeproj` (or `.xcworkspace`) in Xcode.
3. Select an iOS Simulator (e.g., iPhone 16) and press **`Cmd + R`** to build and run.
4. Press **`Cmd + U`** to run the unit test suite.

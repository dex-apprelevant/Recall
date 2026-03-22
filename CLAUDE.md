# Recall

iOS study app built with SwiftUI + SwiftData.

## Build

```bash
cd /Users/dex/Projects/Recall
xcodegen generate
xcodebuild -scheme Recall -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build
```

## Test

```bash
xcodebuild -scheme Recall -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test
```

## Architecture

- **Pattern**: MVVM
- **Data**: SwiftData (iOS 17+)
- **Project**: XcodeGen (`project.yml`)
- **Structure**: Models / ViewModels / Views / Components / Services

## Conventions

- SwiftData `@Model` classes in `Models/`
- `@Observable` `@MainActor` ViewModels (iOS 17+ Observation framework)
- SF Symbols for all icons
- Theme.swift for colors, typography, spacing

# UserDefaultsClient

A lightweight [swift-dependencies](https://github.com/pointfreeco/swift-dependencies) client for reading and writing `UserDefaults` values. It wraps `UserDefaults.standard` behind a testable interface, so features that persist user settings can be tested without side effects.

## Requirements

- iOS 17+
- macOS 14+
- Swift 6

## Installation

Add the package via Swift Package Manager in `Package.swift`:

```swift
.package(url: "https://github.com/swift0r/UserDefaultsClient", from: "1.0.0"),
```

Then add it as a dependency to your target:

```swift
.target(
    name: "MyTarget",
    dependencies: [
        .product(name: "UserDefaultsClient", package: "UserDefaultsClient"),
    ]
),
```

## Usage

Inject `UserDefaultsClient` via the `@Dependency` property wrapper and use it to read or write values:

```swift
import UserDefaultsClient
import Dependencies

@Reducer
struct OnboardingFeature {
    @Dependency(\.userDefaultsClient) var userDefaults

    func reduce(into state: inout State, action: Action) -> Effect<Action> {
        switch action {
        case .finishTapped:
            return .run { send in
                userDefaults.setBool(true, "hasCompletedOnboarding")
                await send(.delegate(.onboardingCompleted))
            }
        // ...
        }
    }
}
```

Reading a value at initialisation time works the same way:

```swift
struct AppFeature {
    struct State {
        var screen: Screen

        init() {
            @Dependency(\.userDefaultsClient) var userDefaults
            screen = userDefaults.bool("hasCompletedOnboarding") ? .main : .onboarding
        }
    }
}
```

### Typed keys

To avoid stringly-typed keys across your app, define a `Key` enum in your app target and add convenience wrappers:

```swift
import UserDefaultsClient

extension UserDefaultsClient {
    enum Key: String {
        case hasCompletedOnboarding
    }

    func bool(_ key: Key) -> Bool { bool(key.rawValue) }
    func setBool(_ value: Bool, _ key: Key) { setBool(value, key.rawValue) }
}
```

### Testing

The `testValue` no-ops by default, so no actual `UserDefaults` are read or written in unit tests:

```swift
withDependencies {
    $0.userDefaultsClient.bool = { _ in true }
} operation: {
    // your test
}
```

## License

MIT — see [LICENSE](LICENSE).

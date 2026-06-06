// Copyright © 2026 Dr. Stefan Lahme. All rights reserved.

import Dependencies
import DependenciesMacros
import Foundation

@DependencyClient
public struct UserDefaultsClient: Sendable {
    public var bool: @Sendable (key: String) -> Bool? = { _ in nil }
    public var setBool: @Sendable (Bool, key: String) -> Void
    public var integer: @Sendable (key: String) -> Int? = { _ in nil }
    public var setInteger: @Sendable (Int, key: String) -> Void
    public var string: @Sendable (key: String) -> String? = { _ in nil }
    public var setString: @Sendable (String, key: String) -> Void
}

extension UserDefaultsClient: DependencyKey {
    public static let liveValue = Self(
        bool: { UserDefaults.standard.bool(forKey: $0) },
        setBool: { UserDefaults.standard.set($0, forKey: $1) },
        integer: { UserDefaults.standard.integer(forKey: $0) },
        setInteger: { UserDefaults.standard.set($0, forKey: $1) },
        string: { UserDefaults.standard.string(forKey: $0) },
        setString: { UserDefaults.standard.set($0, forKey: $1) }
    )
}

extension UserDefaultsClient: TestDependencyKey {
    public static let testValue = Self()
    public static let previewValue = Self.noop
}

public extension UserDefaultsClient {
    static let noop = Self()
}

public extension DependencyValues {
    var userDefaultsClient: UserDefaultsClient {
        get { self[UserDefaultsClient.self] }
        set { self[UserDefaultsClient.self] = newValue }
    }
}

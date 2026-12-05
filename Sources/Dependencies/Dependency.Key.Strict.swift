public import Witnesses

public protocol __DependencyKeyStrict: Witness.Key {}

extension __DependencyKeyStrict {

    public static var testValue: Value {
        // swift-linter:disable:next fatal error outside tests
        // REASON: stopping a test that did not override a strict key is the law of `Dependency.Key.Strict`;
        // `testValue` is a non-throwing requirement of `Witness.Key`, so no error can carry it.
        fatalError(
            """
            '\(Self.self)' is a strict dependency that must be explicitly overridden in tests.

            Override in your test:
                withDependencies {
                    $0[\(Self.self).self] = .testDouble
                } operation: {
                    // ...
                }
            """
        )
    }
}

extension Dependency.Key {

    public typealias Strict = __DependencyKeyStrict
}

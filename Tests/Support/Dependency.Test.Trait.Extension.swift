#if canImport(Testing) && compiler(>=6)
    public import Testing
    public import Dependencies

    extension Trait where Self == __DependencyTestTrait {

        public static var dependencies: Self {
            Self { _ in }
        }

        public static func dependency<Value: Sendable>(
            _ keyPath: some WritableKeyPath<__DependencyValues, Value> & Sendable,
            _ value: @autoclosure @escaping @Sendable () -> Value
        ) -> Self {
            Self { $0[keyPath: keyPath] = value() }
        }

        public static func dependency<Key: Witness.Key>(
            _ value: @autoclosure @escaping @Sendable () -> Key
        ) -> Self where Key.Value == Key {
            Self { $0[Key.self] = value() }
        }

        public static func dependencies(
            _ updateValues: @escaping @Sendable (inout __DependencyValues) -> Void
        ) -> Self {
            Self(updateValues: updateValues)
        }
    }
#endif

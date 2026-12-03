public import Witnesses

@propertyWrapper
public struct Dependency<Value: Sendable>: Sendable {
    /// Reads the value from the dependency values in scope.
    @usableFromInline
    internal let read: @Sendable (__DependencyValues) -> Value

    /// The values in scope where this dependency was created. A read lays the values in scope there over them, so
    /// an object built inside `withDependencies` keeps its overrides when it is used after the scope has ended.
    @usableFromInline
    internal let initial: __DependencyValues

    @usableFromInline
    internal let fileID: StaticString

    @usableFromInline
    internal let line: UInt

    /// Reads the dependency through a key path the caller holds. A key path literal takes the closure initializer.
    @_disfavoredOverload
    @inlinable
    public init(
        _ keyPath: some KeyPath<__DependencyValues, Value> & Sendable,
        fileID: StaticString = #fileID,
        line: UInt = #line
    ) {
        self.init({ $0[keyPath: keyPath] }, fileID: fileID, line: line)
    }

    @inlinable
    public init<Key: Dependency.Key>(
        _ key: Key.Type,
        fileID: StaticString = #fileID,
        line: UInt = #line
    ) where Key.Value == Value {
        self.read = { $0[Key.self] }
        self.initial = __DependencyContext.current
        self.fileID = fileID
        self.line = line
    }

    /// Reads the dependency through a closure. A key path literal, `@Dependency(\.value)`, converts to this closure.
    @inlinable
    public init(
        _ read: @escaping @Sendable (__DependencyValues) -> Value,
        fileID: StaticString = #fileID,
        line: UInt = #line
    ) {
        self.read = read
        self.initial = __DependencyContext.current
        self.fileID = fileID
        self.line = line
    }

    /// A property wrapper's `wrappedValue` has to be declared in its body.
    @inlinable
    public var wrappedValue: Value {
        read(initial.merging(__DependencyContext.current))
    }
}

extension Dependency {
    public typealias Values = __DependencyValues

    public typealias Continuation = Witness.Context.Escaped

    public typealias Context = __DependencyContext
}

extension Dependency {

    public typealias Error = Witness.Unimplemented.Error
}

extension Dependency {

    public typealias Key = Witness.Key
}

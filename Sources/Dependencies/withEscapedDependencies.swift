public import Witnesses

@inlinable
// swift-linter:disable:next compound identifier
// REASON: swift-dependencies' name for this entry point; this package mirrors that API.
public func withEscapedDependencies<R, E: Swift.Error>(
    _ operation: (Witness.Context.Escaped) throws(E) -> R
) throws(E) -> R {
    try Witness.Context.withEscaped(operation)
}

@inlinable
// swift-linter:disable:next compound identifier
// REASON: swift-dependencies' name for this entry point; this package mirrors that API.
public func withEscapedDependencies<R, E: Swift.Error>(
    _ operation: (Witness.Context.Escaped) async throws(E) -> R
) async throws(E) -> R {
    try await Witness.Context.withEscaped(operation)
}

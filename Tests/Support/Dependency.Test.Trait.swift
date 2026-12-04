#if canImport(Testing) && compiler(>=6)
    public import Testing
    public import Dependencies
    import Dependency
    import Witnesses

    @_documentation(visibility: private)
    public struct __DependencyTestTrait: TestScoping, TestTrait, SuiteTrait {

        let updateValues: @Sendable (inout __DependencyValues) -> Void
    }

    extension __DependencyTestTrait {

        @TaskLocal static var isRoot = true

        public var isRecursive: Bool { true }

        // swift-linter:disable:next compound identifier
        // REASON: `provideScope(for:testCase:performing:)` is the requirement of Swift Testing's `TestScoping`.
        @concurrent public func provideScope(
            for test: Testing.Test,
            testCase: Testing.Test.Case?,
            // swift-linter:disable:next untyped throws
            // REASON: the signature of `TestScoping.provideScope`, which Swift Testing declares with untyped throws.
            performing function: @Sendable @concurrent () async throws -> Void
                // swift-linter:disable:next untyped throws
                // REASON: the signature of `TestScoping.provideScope`, which Swift Testing declares with untyped throws.
        ) async throws {
            let isRoot = Self.isRoot
            try await __DependencyContext.$root.withValue(
                isRoot ? __DependencyContext.Root() : __DependencyContext.root
            ) {
                try await Witness.Context._withScope(
                    mode: .test,
                    { witnessValues, l1Values in
                        if isRoot {
                            witnessValues = Witness.Values()

                            l1Values = Dependency::Dependency.Values.forTesting()
                        }
                        var depValues = __DependencyValues(
                            _witnessValues: witnessValues,
                            _l1Values: l1Values,
                            _mode: .test
                        )
                        updateValues(&depValues)
                        witnessValues = depValues._witnessValues
                        l1Values = depValues._l1Values
                    },
                    operation: {
                        try await Self.$isRoot.withValue(false) {
                            try await function()
                        }
                    }
                )
            }
        }
    }

    extension Dependencies.Dependency.Test {

        public typealias _Trait = __DependencyTestTrait
    }
#endif

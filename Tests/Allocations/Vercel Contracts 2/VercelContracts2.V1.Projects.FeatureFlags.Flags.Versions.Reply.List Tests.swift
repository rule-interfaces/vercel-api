#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import JSON
    import Testing
    import Vercel_Contracts_2

    extension Allocations {
        @Test
        func `Reply of a flag's versions`() throws {
            let pagination = try JSON.parse("{}")
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List.init(pagination:versions:)", expected: 0) {
                Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.Reply.List(pagination: pagination, versions: []))
            }
        }
    }
#endif

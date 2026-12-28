#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_13

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts13.V1.Projects.Avatar.Create.route", expected: 3) { Benchmark.consume(VercelContracts13.V1.Projects.Avatar.Create.route) }
            Self.record("VercelContracts13.V1.Projects.Avatar.Delete.route", expected: 3) { Benchmark.consume(VercelContracts13.V1.Projects.Avatar.Delete.route) }
        }
    }
#endif

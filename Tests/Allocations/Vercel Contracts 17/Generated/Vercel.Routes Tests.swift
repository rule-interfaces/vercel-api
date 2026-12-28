#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_17

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts17.V10.Projects.List.route", expected: 2) { Benchmark.consume(VercelContracts17.V10.Projects.List.route) }
            Self.record("VercelContracts17.V10.Projects.Add.route", expected: 3) { Benchmark.consume(VercelContracts17.V10.Projects.Add.route) }
        }
    }
#endif

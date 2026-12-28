#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_16

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts16.V9.Projects.Get.route", expected: 2) { Benchmark.consume(VercelContracts16.V9.Projects.Get.route) }
            Self.record("VercelContracts16.V9.Projects.Update.route", expected: 2) { Benchmark.consume(VercelContracts16.V9.Projects.Update.route) }
            Self.record("VercelContracts16.V9.Projects.Delete.route", expected: 2) { Benchmark.consume(VercelContracts16.V9.Projects.Delete.route) }
        }
    }
#endif

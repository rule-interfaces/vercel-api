#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_18

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts18.V2.Get.route", expected: 2) { Benchmark.consume(VercelContracts18.V2.Get.route) }
        }
    }
#endif

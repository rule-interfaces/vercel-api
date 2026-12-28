#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_15

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts15.V13.Deployments.Get.route", expected: 2) { Benchmark.consume(VercelContracts15.V13.Deployments.Get.route) }
            Self.record("VercelContracts15.V13.Deployments.Delete.route", expected: 2) { Benchmark.consume(VercelContracts15.V13.Deployments.Delete.route) }
            Self.record("VercelContracts15.V13.Deployments.Create.route", expected: 2) { Benchmark.consume(VercelContracts15.V13.Deployments.Create.route) }
        }
    }
#endif

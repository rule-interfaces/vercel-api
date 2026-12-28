#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts2.V1.Projects.Routes.Generate.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Generate.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Versions.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Versions.List.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Versions.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Versions.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.List.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Replace.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Update.route) }
            Self.record("VercelContracts2.V1.Projects.Rollback.UpdateDescription.Update.route", expected: 4) {
                Benchmark.consume(VercelContracts2.V1.Projects.Rollback.UpdateDescription.Update.route)
            }
            Self.record("VercelContracts2.V1.Projects.Rollback.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Rollback.Update.route) }
            Self.record("VercelContracts2.V1.Projects.Microfrontends.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Microfrontends.Update.route) }
        }
    }
#endif

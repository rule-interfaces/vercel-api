#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_14

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.GetQuery.route", expected: 2) { Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.GetQuery.route) }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.Replace.route", expected: 2) { Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.Replace.route) }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.UpdateQuery.route", expected: 2) { Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.UpdateQuery.route) }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.GetConfigVersion.route", expected: 3) {
                Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.GetConfigVersion.route)
            }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.UpdateConfigVersion.route", expected: 2) {
                Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.UpdateConfigVersion.route)
            }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.Delete.route", expected: 2) { Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.Delete.route) }
            Self.record("VercelContracts14.V1.Security.Firewall.TeamConfig.Activate.route", expected: 3) { Benchmark.consume(VercelContracts14.V1.Security.Firewall.TeamConfig.Activate.route) }
        }
    }
#endif

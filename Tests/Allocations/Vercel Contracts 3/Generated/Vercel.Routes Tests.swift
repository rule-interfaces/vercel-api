#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts3.V1.Projects.Promote.Aliases.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Projects.Promote.Aliases.List.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.GenerateRule.Create.route)
            }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.Get.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.Replace.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.Replace.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.Update.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.Update.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.GetConfigVersion.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.GetConfigVersion.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.Delete.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.Config.Activate.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Security.Firewall.Config.Activate.route) }
            Self.record("VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.List.route", expected: 2) {
                Benchmark.consume(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.List.route)
            }
        }
    }
#endif

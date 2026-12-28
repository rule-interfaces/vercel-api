#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_11

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts11.V3.Deployments.Events.List.route", expected: 3) { Benchmark.consume(VercelContracts11.V3.Deployments.Events.List.route) }
            Self.record("VercelContracts11.V3.Deployments.Events.ListStream.route", expected: 3) { Benchmark.consume(VercelContracts11.V3.Deployments.Events.ListStream.route) }
            Self.record("VercelContracts11.V3.Domains.Update.route", expected: 2) { Benchmark.consume(VercelContracts11.V3.Domains.Update.route) }
            Self.record("VercelContracts11.V3.Events.List.route", expected: 2) { Benchmark.consume(VercelContracts11.V3.Events.List.route) }
            Self.record("VercelContracts11.V3.Sandboxes.Sessions.Snapshot.route", expected: 3) { Benchmark.consume(VercelContracts11.V3.Sandboxes.Sessions.Snapshot.route) }
            Self.record("VercelContracts11.V3.Sandboxes.Create.route", expected: 2) { Benchmark.consume(VercelContracts11.V3.Sandboxes.Create.route) }
            Self.record("VercelContracts11.V3.Sandboxes.Fork.route", expected: 3) { Benchmark.consume(VercelContracts11.V3.Sandboxes.Fork.route) }
            Self.record("VercelContracts11.V3.Teams.Members.List.route", expected: 3) { Benchmark.consume(VercelContracts11.V3.Teams.Members.List.route) }
            Self.record("VercelContracts11.V3.User.Tokens.Create.route", expected: 2) { Benchmark.consume(VercelContracts11.V3.User.Tokens.Create.route) }
            Self.record("VercelContracts11.V3.User.Tokens.Delete.route", expected: 2) { Benchmark.consume(VercelContracts11.V3.User.Tokens.Delete.route) }
            Self.record("VercelContracts11.V12.Deployments.Cancel.Update.route", expected: 3) { Benchmark.consume(VercelContracts11.V12.Deployments.Cancel.Update.route) }
            Self.record("VercelContracts11.V5.Domains.Records.List.route", expected: 3) { Benchmark.consume(VercelContracts11.V5.Domains.Records.List.route) }
            Self.record("VercelContracts11.V5.Domains.Get.route", expected: 2) { Benchmark.consume(VercelContracts11.V5.Domains.Get.route) }
            Self.record("VercelContracts11.V5.Domains.List.route", expected: 2) { Benchmark.consume(VercelContracts11.V5.Domains.List.route) }
            Self.record("VercelContracts11.V5.User.Tokens.Get.route", expected: 2) { Benchmark.consume(VercelContracts11.V5.User.Tokens.Get.route) }
            Self.record("VercelContracts11.Domains.Records.Replace.route", expected: 3) { Benchmark.consume(VercelContracts11.Domains.Records.Replace.route) }
            Self.record("VercelContracts11.Domains.Records.Get.route", expected: 2) { Benchmark.consume(VercelContracts11.Domains.Records.Get.route) }
            Self.record("VercelContracts11.V6.Domains.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts11.V6.Domains.Config.Get.route) }
            Self.record("VercelContracts11.V6.Domains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts11.V6.Domains.Delete.route) }
            Self.record("VercelContracts11.V6.User.Tokens.List.route", expected: 2) { Benchmark.consume(VercelContracts11.V6.User.Tokens.List.route) }
            Self.record("VercelContracts11.V6.Deployments.Files.List.route", expected: 3) { Benchmark.consume(VercelContracts11.V6.Deployments.Files.List.route) }
            Self.record("VercelContracts11.V7.Domains.Create.route", expected: 2) { Benchmark.consume(VercelContracts11.V7.Domains.Create.route) }
            Self.record("VercelContracts11.V7.Deployments.List.route", expected: 5) { Benchmark.consume(VercelContracts11.V7.Deployments.List.route) }
        }
    }
#endif

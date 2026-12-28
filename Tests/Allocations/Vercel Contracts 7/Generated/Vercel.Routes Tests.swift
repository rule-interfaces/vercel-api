#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_7

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts7.V1.ApiKeys.Quota.Update.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.ApiKeys.Quota.Update.route) }
            Self.record("VercelContracts7.V1.ApiKeys.Create.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.ApiKeys.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Sign.Message.Create.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Sign.Message.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Sign.Token.Create.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Sign.Token.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Keys.Create.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Keys.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Keys.Activate.route", expected: 4) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Keys.Activate.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Keys.Revoke.route", expected: 4) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Keys.Revoke.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Policies.Create.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Policies.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Policies.Update.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Policies.Update.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Policies.Delete.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Policies.Delete.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.List.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.List.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Create.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Create.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Get.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Get.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Update.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Update.route) }
            Self.record("VercelContracts7.V1.Kms.Issuers.Delete.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Kms.Issuers.Delete.route) }
            Self.record("VercelContracts7.V1.Microfrontends.Groups.Projects.List.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Microfrontends.Groups.Projects.List.route) }
            Self.record("VercelContracts7.V1.Microfrontends.Groups.List.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Microfrontends.Groups.List.route) }
            Self.record("VercelContracts7.V1.Microfrontends.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts7.V1.Microfrontends.Config.Get.route) }
            Self.record("VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Get.route", expected: 3) {
                Benchmark.consume(VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Get.route)
            }
            Self.record("VercelContracts7.V1.Microfrontends.Group.Create.route", expected: 2) { Benchmark.consume(VercelContracts7.V1.Microfrontends.Group.Create.route) }
        }
    }
#endif

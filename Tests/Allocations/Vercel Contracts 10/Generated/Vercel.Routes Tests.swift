#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_10

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts10.AiGateway.ByokCredentials.List.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.ByokCredentials.List.Get.route) }
            Self.record("VercelContracts10.AiGateway.ByokCredentials.Create.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.ByokCredentials.Create.route) }
            Self.record("VercelContracts10.AiGateway.ByokCredentials.Get.route", expected: 4) { Benchmark.consume(VercelContracts10.AiGateway.ByokCredentials.Get.route) }
            Self.record("VercelContracts10.AiGateway.ByokCredentials.Update.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.ByokCredentials.Update.route) }
            Self.record("VercelContracts10.AiGateway.ByokCredentials.Delete.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.ByokCredentials.Delete.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.List.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.List.Get.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.GetQuery.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.GetQuery.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.Create.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.Create.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.UpdateQuery.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.UpdateQuery.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.DeleteQuery.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.DeleteQuery.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.GetVmcSlug.route", expected: 4) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.GetVmcSlug.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.UpdateVmcSlug.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.UpdateVmcSlug.route) }
            Self.record("VercelContracts10.AiGateway.VirtualModelConfigs.DeleteVmcSlug.route", expected: 3) { Benchmark.consume(VercelContracts10.AiGateway.VirtualModelConfigs.DeleteVmcSlug.route) }
            Self.record("VercelContracts10.AiGateway.Rules.List.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Rules.List.route) }
            Self.record("VercelContracts10.AiGateway.Rules.Create.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Rules.Create.route) }
            Self.record("VercelContracts10.AiGateway.Rules.Update.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Rules.Update.route) }
            Self.record("VercelContracts10.AiGateway.Rules.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Rules.Delete.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.List.Get.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.List.Get.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.Defaults.List.Get.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.Defaults.List.Get.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.Defaults.Replace.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.Defaults.Replace.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.Defaults.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.Defaults.Delete.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.Replace.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.Replace.route) }
            Self.record("VercelContracts10.AiGateway.Budgets.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.AiGateway.Budgets.Delete.route) }
            Self.record("VercelContracts10.V8.Artifacts.Events.Create.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Events.Create.route) }
            Self.record("VercelContracts10.V8.Artifacts.Status.Get.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Status.Get.route) }
            Self.record("VercelContracts10.V8.Artifacts.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V8.Artifacts.Get.route) }
            Self.record("VercelContracts10.V8.Artifacts.Replace.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Replace.route) }
            Self.record("VercelContracts10.V8.Artifacts.Head.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Head.route) }
            Self.record("VercelContracts10.V8.Artifacts.Create.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Create.route) }
            Self.record("VercelContracts10.V8.Artifacts.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Artifacts.Delete.route) }
            Self.record("VercelContracts10.V8.Certs.Get.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Certs.Get.route) }
            Self.record("VercelContracts10.V8.Certs.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Certs.Delete.route) }
            Self.record("VercelContracts10.V8.Certs.List.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Certs.List.route) }
            Self.record("VercelContracts10.V8.Certs.Create.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Certs.Create.route) }
            Self.record("VercelContracts10.V8.Certs.Replace.route", expected: 2) { Benchmark.consume(VercelContracts10.V8.Certs.Replace.route) }
            Self.record("VercelContracts10.V8.Deployments.Files.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V8.Deployments.Files.Get.route) }
            Self.record("VercelContracts10.V2.Manifests.Get.route", expected: 4) { Benchmark.consume(VercelContracts10.V2.Manifests.Get.route) }
            Self.record("VercelContracts10.V2.Manifests.Replace.route", expected: 3) { Benchmark.consume(VercelContracts10.V2.Manifests.Replace.route) }
            Self.record("VercelContracts10.V2.Manifests.Delete.route", expected: 3) { Benchmark.consume(VercelContracts10.V2.Manifests.Delete.route) }
            Self.record("VercelContracts10.V2.Manifests.Head.route", expected: 3) { Benchmark.consume(VercelContracts10.V2.Manifests.Head.route) }
            Self.record("VercelContracts10.V2.Tags.List.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V2.Tags.List.Get.route) }
            Self.record("VercelContracts10.V2.VercelCi.Invocations.List.route", expected: 6) { Benchmark.consume(VercelContracts10.V2.VercelCi.Invocations.List.route) }
            Self.record("VercelContracts10.V2.VercelCi.Branches.List.route", expected: 2) { Benchmark.consume(VercelContracts10.V2.VercelCi.Branches.List.route) }
            Self.record("VercelContracts10.V2.Aliases.Delete.route", expected: 2) { Benchmark.consume(VercelContracts10.V2.Aliases.Delete.route) }
            Self.record("VercelContracts10.V9.Domains.Verification.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Domains.Verification.Get.route) }
            Self.record("VercelContracts10.V9.Domains.Claim.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Domains.Claim.route) }
            Self.record("VercelContracts10.V9.Projects.CustomEnvironments.List.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.CustomEnvironments.List.route) }
            Self.record("VercelContracts10.V9.Projects.CustomEnvironments.Create.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.CustomEnvironments.Create.route) }
            Self.record("VercelContracts10.V9.Projects.CustomEnvironments.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.CustomEnvironments.Get.route) }
            Self.record("VercelContracts10.V9.Projects.CustomEnvironments.Update.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.CustomEnvironments.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts10.V9.Projects.CustomEnvironments.Delete.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.CustomEnvironments.Delete.route) }
            Self.record("VercelContracts10.V9.Projects.Domains.List.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Domains.List.route) }
            Self.record("VercelContracts10.V9.Projects.Domains.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Domains.Get.route) }
            Self.record("VercelContracts10.V9.Projects.Domains.Update.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Domains.Update.route) }
            Self.record("VercelContracts10.V9.Projects.Domains.Delete.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Domains.Delete.route) }
            Self.record("VercelContracts10.V9.Projects.Domains.Verify.route", expected: 4) { Benchmark.consume(VercelContracts10.V9.Projects.Domains.Verify.route) }
            Self.record("VercelContracts10.V9.Projects.Env.Update.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Env.Update.route) }
            Self.record("VercelContracts10.V9.Projects.Env.Delete.route", expected: 3) { Benchmark.consume(VercelContracts10.V9.Projects.Env.Delete.route) }
            Self.record("VercelContracts10.V10.Projects.Env.Get.route", expected: 3) { Benchmark.consume(VercelContracts10.V10.Projects.Env.Get.route) }
            Self.record("VercelContracts10.V10.Projects.Env.Create.route", expected: 3) { Benchmark.consume(VercelContracts10.V10.Projects.Env.Create.route) }
            Self.record("VercelContracts10.V10.Projects.Promote.Update.route", expected: 3) { Benchmark.consume(VercelContracts10.V10.Projects.Promote.Update.route) }
        }
    }
#endif

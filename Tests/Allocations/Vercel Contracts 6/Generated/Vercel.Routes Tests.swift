#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_6

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts6.V3.Deployments.Events.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V3.Deployments.Events.List.route) }
            Self.record("VercelContracts6.V3.Deployments.Events.ListStream.route", expected: 3) { Benchmark.consume(VercelContracts6.V3.Deployments.Events.ListStream.route) }
            Self.record("VercelContracts6.V3.Domains.Update.route", expected: 2) { Benchmark.consume(VercelContracts6.V3.Domains.Update.route) }
            Self.record("VercelContracts6.V3.Events.List.route", expected: 2) { Benchmark.consume(VercelContracts6.V3.Events.List.route) }
            Self.record("VercelContracts6.V3.Sandboxes.Sessions.Snapshot.route", expected: 3) { Benchmark.consume(VercelContracts6.V3.Sandboxes.Sessions.Snapshot.route) }
            Self.record("VercelContracts6.V3.Sandboxes.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V3.Sandboxes.Create.route) }
            Self.record("VercelContracts6.V3.Sandboxes.Fork.route", expected: 3) { Benchmark.consume(VercelContracts6.V3.Sandboxes.Fork.route) }
            Self.record("VercelContracts6.V3.Teams.Members.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V3.Teams.Members.List.route) }
            Self.record("VercelContracts6.V3.User.Tokens.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V3.User.Tokens.Create.route) }
            Self.record("VercelContracts6.V3.User.Tokens.Delete.route", expected: 2) { Benchmark.consume(VercelContracts6.V3.User.Tokens.Delete.route) }
            Self.record("VercelContracts6.V13.Deployments.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.V13.Deployments.Get.route) }
            Self.record("VercelContracts6.V13.Deployments.Delete.route", expected: 2) { Benchmark.consume(VercelContracts6.V13.Deployments.Delete.route) }
            Self.record("VercelContracts6.V13.Deployments.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V13.Deployments.Create.route) }
            Self.record("VercelContracts6.V12.Deployments.Cancel.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.V12.Deployments.Cancel.Update.route) }
            Self.record("VercelContracts6.V5.Domains.Records.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V5.Domains.Records.List.route) }
            Self.record("VercelContracts6.V5.Domains.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.V5.Domains.Get.route) }
            Self.record("VercelContracts6.V5.Domains.List.route", expected: 2) { Benchmark.consume(VercelContracts6.V5.Domains.List.route) }
            Self.record("VercelContracts6.V5.User.Tokens.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.V5.User.Tokens.Get.route) }
            Self.record("VercelContracts6.Domains.Records.Replace.route", expected: 3) { Benchmark.consume(VercelContracts6.Domains.Records.Replace.route) }
            Self.record("VercelContracts6.Domains.Records.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.Domains.Records.Get.route) }
            Self.record("VercelContracts6.V6.Domains.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts6.V6.Domains.Config.Get.route) }
            Self.record("VercelContracts6.V6.Domains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts6.V6.Domains.Delete.route) }
            Self.record("VercelContracts6.V6.User.Tokens.List.route", expected: 2) { Benchmark.consume(VercelContracts6.V6.User.Tokens.List.route) }
            Self.record("VercelContracts6.V6.Deployments.Files.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V6.Deployments.Files.List.route) }
            Self.record("VercelContracts6.V9.Domains.Verification.Get.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Domains.Verification.Get.route) }
            Self.record("VercelContracts6.V9.Domains.Claim.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Domains.Claim.route) }
            Self.record("VercelContracts6.V9.Projects.CustomEnvironments.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.CustomEnvironments.List.route) }
            Self.record("VercelContracts6.V9.Projects.CustomEnvironments.Create.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.CustomEnvironments.Create.route) }
            Self.record("VercelContracts6.V9.Projects.CustomEnvironments.Get.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.CustomEnvironments.Get.route) }
            Self.record("VercelContracts6.V9.Projects.CustomEnvironments.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.CustomEnvironments.Update.route) }
            Self.record("VercelContracts6.V9.Projects.CustomEnvironments.Delete.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.CustomEnvironments.Delete.route) }
            Self.record("VercelContracts6.V9.Projects.Domains.List.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Domains.List.route) }
            Self.record("VercelContracts6.V9.Projects.Domains.Get.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Domains.Get.route) }
            Self.record("VercelContracts6.V9.Projects.Domains.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Domains.Update.route) }
            Self.record("VercelContracts6.V9.Projects.Domains.Delete.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Domains.Delete.route) }
            Self.record("VercelContracts6.V9.Projects.Domains.Verify.route", expected: 4) { Benchmark.consume(VercelContracts6.V9.Projects.Domains.Verify.route) }
            Self.record("VercelContracts6.V9.Projects.Env.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Env.Update.route) }
            Self.record("VercelContracts6.V9.Projects.Env.Delete.route", expected: 3) { Benchmark.consume(VercelContracts6.V9.Projects.Env.Delete.route) }
            Self.record("VercelContracts6.V9.Projects.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.V9.Projects.Get.route) }
            Self.record("VercelContracts6.V9.Projects.Update.route", expected: 2) { Benchmark.consume(VercelContracts6.V9.Projects.Update.route) }
            Self.record("VercelContracts6.V9.Projects.Delete.route", expected: 2) { Benchmark.consume(VercelContracts6.V9.Projects.Delete.route) }
            Self.record("VercelContracts6.V7.Domains.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V7.Domains.Create.route) }
            Self.record("VercelContracts6.V7.Deployments.List.route", expected: 5) { Benchmark.consume(VercelContracts6.V7.Deployments.List.route) }
            Self.record("VercelContracts6.V10.Projects.Env.Get.route", expected: 3) { Benchmark.consume(VercelContracts6.V10.Projects.Env.Get.route) }
            Self.record("VercelContracts6.V10.Projects.Env.Create.route", expected: 3) { Benchmark.consume(VercelContracts6.V10.Projects.Env.Create.route) }
            Self.record("VercelContracts6.V10.Projects.Promote.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.V10.Projects.Promote.Update.route) }
            Self.record("VercelContracts6.V10.Projects.List.route", expected: 2) { Benchmark.consume(VercelContracts6.V10.Projects.List.route) }
            Self.record("VercelContracts6.V10.Projects.Add.route", expected: 3) { Benchmark.consume(VercelContracts6.V10.Projects.Add.route) }
            Self.record("VercelContracts6.V11.Projects.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V11.Projects.Create.route) }
            Self.record("VercelContracts6.Projects.TransferRequest.Replace.route", expected: 3) { Benchmark.consume(VercelContracts6.Projects.TransferRequest.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts6.Projects.TransferRequestIdOrName.route", expected: 3) { Benchmark.consume(VercelContracts6.Projects.TransferRequestIdOrName.route) }
            Self.record("VercelContracts6.V4.Sandboxes.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.V4.Sandboxes.Create.route) }
            Self.record("VercelContracts6.V4.Aliases.List.route", expected: 2) { Benchmark.consume(VercelContracts6.V4.Aliases.List.route) }
            Self.record("VercelContracts6.V4.Aliases.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.V4.Aliases.Get.route) }
            Self.record("VercelContracts6.SpeedInsights.Toggle.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.SpeedInsights.Toggle.Create.route) }
            Self.record("VercelContracts6.Storage.Stores.Blob.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.Storage.Stores.Blob.Create.route) }
            Self.record("VercelContracts6.Storage.Stores.Blob.Delete.route", expected: 2) { Benchmark.consume(VercelContracts6.Storage.Stores.Blob.Delete.route) }
            Self.record("VercelContracts6.Storage.Stores.Get.route", expected: 2) { Benchmark.consume(VercelContracts6.Storage.Stores.Get.route) }
            Self.record("VercelContracts6.Web.Insights.Toggle.Create.route", expected: 2) { Benchmark.consume(VercelContracts6.Web.Insights.Toggle.Create.route) }
            Self.record("VercelContracts6.Aliases.ProtectionBypass.Update.route", expected: 3) { Benchmark.consume(VercelContracts6.Aliases.ProtectionBypass.Update.route) }
        }
    }
#endif

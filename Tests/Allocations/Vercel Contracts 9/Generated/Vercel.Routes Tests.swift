#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_9

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts9.V1.Webhooks.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V1.Webhooks.List.route) }
            Self.record("VercelContracts9.V1.Webhooks.Create.route", expected: 2) { Benchmark.consume(VercelContracts9.V1.Webhooks.Create.route) }
            Self.record("VercelContracts9.V1.Webhooks.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V1.Webhooks.Get.route) }
            Self.record("VercelContracts9.V1.Webhooks.Delete.route", expected: 2) { Benchmark.consume(VercelContracts9.V1.Webhooks.Delete.route) }
            Self.record("VercelContracts9.V2.Deployments.CheckRuns.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.CheckRuns.List.route) }
            Self.record("VercelContracts9.V2.Deployments.CheckRuns.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.CheckRuns.Create.route) }
            Self.record("VercelContracts9.V2.Deployments.CheckRuns.Get.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.CheckRuns.Get.route) }
            Self.record("VercelContracts9.V2.Deployments.CheckRuns.Update.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.CheckRuns.Update.route) }
            Self.record("VercelContracts9.V2.Deployments.Aliases.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.Aliases.List.route) }
            Self.record("VercelContracts9.V2.Deployments.Aliases.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Deployments.Aliases.Create.route) }
            Self.record("VercelContracts9.V2.Connect.Connectors.Projects.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Connect.Connectors.Projects.List.route) }
            Self.record("VercelContracts9.V2.Connect.Connectors.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Connect.Connectors.List.route) }
            Self.record("VercelContracts9.V2.Connect.Connectors.Update.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Connect.Connectors.Update.route) }
            Self.record("VercelContracts9.V2.Connect.Projects.Connectors.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Connect.Projects.Connectors.List.route) }
            Self.record("VercelContracts9.V2.Domains.Records.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Domains.Records.Create.route) }
            Self.record("VercelContracts9.V2.Domains.Records.Delete.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Domains.Records.Delete.route) }
            Self.record("VercelContracts9.V2.Teams.FeatureFlags.Flags.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Teams.FeatureFlags.Flags.List.route) }
            Self.record("VercelContracts9.V2.Teams.Invite.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Teams.Invite.route) }
            Self.record("VercelContracts9.V2.Teams.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Teams.Get.route) }
            Self.record("VercelContracts9.V2.Teams.Update.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Teams.Update.route) }
            Self.record("VercelContracts9.V2.Teams.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Teams.List.route) }
            Self.record("VercelContracts9.V2.Integrations.LogDrains.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Integrations.LogDrains.List.route) }
            Self.record("VercelContracts9.V2.Integrations.LogDrains.Create.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Integrations.LogDrains.Create.route) }
            Self.record("VercelContracts9.V2.Observability.Query.Create.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Observability.Query.Create.route) }
            Self.record("VercelContracts9.V2.Observability.Schema.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Observability.Schema.Get.route) }
            Self.record("VercelContracts9.V2.Observability.Schema.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Observability.Schema.List.route) }
            Self.record("VercelContracts9.V2.Projects.RollingRelease.Stages.HealthChecks.List.route", expected: 5) {
                Benchmark.consume(VercelContracts9.V2.Projects.RollingRelease.Stages.HealthChecks.List.route)
            }
            Self.record("VercelContracts9.V2.Projects.RollingRelease.Get.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.RollingRelease.Get.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.Runs.List.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.Runs.List.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.List.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.Create.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.Get.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.Get.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.Update.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.Update.route) }
            Self.record("VercelContracts9.V2.Projects.Checks.Delete.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.Checks.Delete.route) }
            Self.record("VercelContracts9.V2.Projects.FeatureFlags.Flags.List.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Projects.FeatureFlags.Flags.List.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Drives.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Drives.List.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Drives.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Drives.Get.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Drives.Update.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Drives.Update.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Drives.Delete.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Drives.Delete.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Drives.Fork.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Drives.Fork.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Snapshots.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Snapshots.List.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Snapshots.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Snapshots.Get.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Snapshots.Delete.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Snapshots.Delete.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Get.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Get.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.GetStream.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.GetStream.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Get.reply", expected: 1) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Logs.Get.reply) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdQuery.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdQuery.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Create.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.CreateStream.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.CreateStream.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdCmdId.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.GetSessionIdCmdId.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Kill.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Kill.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Cmd.Stdin.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Cmd.Stdin.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Fs.Read.Create.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Fs.Mkdir.Create.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Fs.Write.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Fs.Write.Create.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.List.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Get.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Stop.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Stop.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.ExtendTimeout.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.ExtendTimeout.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.NetworkPolicy.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.NetworkPolicy.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Sessions.Snapshot.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Sessions.Snapshot.route) }
            Self.record("VercelContracts9.V2.Sandboxes.List.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.List.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Create.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Create.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Get.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Get.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Update.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Update.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Delete.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Delete.route) }
            Self.record("VercelContracts9.V2.Sandboxes.Fork.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Sandboxes.Fork.route) }
            Self.record("VercelContracts9.V2.Files.Create.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.Files.Create.route) }
            Self.record("VercelContracts9.V2.User.Get.route", expected: 2) { Benchmark.consume(VercelContracts9.V2.User.Get.route) }
            Self.record("VercelContracts9.V2.Blobs.Uploads.Get.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Uploads.Get.route) }
            Self.record("VercelContracts9.V2.Blobs.Uploads.Replace.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Uploads.Replace.route) }
            Self.record("VercelContracts9.V2.Blobs.Uploads.Update.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Uploads.Update.route) }
            Self.record("VercelContracts9.V2.Blobs.Uploads.Delete.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Uploads.Delete.route) }
            Self.record("VercelContracts9.V2.Blobs.Uploads.Create.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Uploads.Create.route) }
            Self.record("VercelContracts9.V2.Blobs.Get.route", expected: 4) { Benchmark.consume(VercelContracts9.V2.Blobs.Get.route) }
            Self.record("VercelContracts9.V2.Blobs.Delete.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Delete.route) }
            Self.record("VercelContracts9.V2.Blobs.Head.route", expected: 3) { Benchmark.consume(VercelContracts9.V2.Blobs.Head.route) }
        }
    }
#endif

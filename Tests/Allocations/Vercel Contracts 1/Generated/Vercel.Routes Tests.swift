#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts1.V1.Projects.Daemons.Instances.Replace.route", expected: 4) { Benchmark.consume(VercelContracts1.V1.Projects.Daemons.Instances.Replace.route) }
            Self.record("VercelContracts1.V1.Projects.Daemons.Instances.Restart.route", expected: 5) { Benchmark.consume(VercelContracts1.V1.Projects.Daemons.Instances.Restart.route) }
            Self.record("VercelContracts1.V1.Projects.Daemons.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Daemons.List.route) }
            Self.record("VercelContracts1.V1.Projects.Members.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Members.List.route) }
            Self.record("VercelContracts1.V1.Projects.Members.Create.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Members.Create.route) }
            Self.record("VercelContracts1.V1.Projects.Members.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Members.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.Traces.Session.Create.route", expected: 2) { Benchmark.consume(VercelContracts1.V1.Projects.Traces.Session.Create.route) }
            Self.record("VercelContracts1.V1.Projects.Traces.List.route", expected: 2) { Benchmark.consume(VercelContracts1.V1.Projects.Traces.List.route) }
            Self.record("VercelContracts1.V1.Projects.SharedConnectLinks.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.SharedConnectLinks.Update.route) }
            Self.record("VercelContracts1.V1.Projects.Domains.Move.route", expected: 4) { Benchmark.consume(VercelContracts1.V1.Projects.Domains.Move.route) }
            Self.record("VercelContracts1.V1.Projects.Env.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Env.Get.route) }
            Self.record("VercelContracts1.V1.Projects.Env.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.Env.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Billing.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Billing.Get.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Config.Get.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Config.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Config.Update.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Config.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Config.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Create.route)
            }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Start.Create.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Start.Create.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Complete.Create.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Complete.Create.route) }
            Self.record("VercelContracts1.V1.Projects.RollingRelease.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.RollingRelease.Get.route) }
            Self.record("VercelContracts1.V1.Projects.ProtectionBypass.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.ProtectionBypass.Update.route) }
            Self.record("VercelContracts1.V1.Projects.TrustedSources.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.TrustedSources.List.route) }
            Self.record("VercelContracts1.V1.Projects.TrustedSources.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.TrustedSources.Update.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Overrides.Sign.Create.route)
            }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.List.route", expected: 4) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.Replace.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.Replace.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.Get.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.Update.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Flags.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Flags.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Settings.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Settings.Get.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Settings.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Settings.Update.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Labels.Counts.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Labels.Lookup.Create.route)
            }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Labels.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Labels.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Segments.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Segments.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Segments.Replace.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Segments.Replace.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Segments.Get.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Segments.Get.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Segments.Update.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Segments.Update.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Segments.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Segments.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Replace.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Replace.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Connections.List.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Connections.List.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Connections.Replace.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Connections.Replace.route) }
            Self.record("VercelContracts1.V1.Projects.FeatureFlags.Connections.Delete.route", expected: 3) { Benchmark.consume(VercelContracts1.V1.Projects.FeatureFlags.Connections.Delete.route) }
            Self.record("VercelContracts1.V1.Projects.Deployments.RuntimeLogs.Get.route", expected: 4) { Benchmark.consume(VercelContracts1.V1.Projects.Deployments.RuntimeLogs.Get.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts2.V1.Projects.Daemons.Instances.Replace.route", expected: 4) { Benchmark.consume(VercelContracts2.V1.Projects.Daemons.Instances.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.Daemons.Instances.Restart.route", expected: 5) { Benchmark.consume(VercelContracts2.V1.Projects.Daemons.Instances.Restart.route) }
            Self.record("VercelContracts2.V1.Projects.Daemons.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Daemons.List.route) }
            Self.record("VercelContracts2.V1.Projects.Members.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Members.List.route) }
            Self.record("VercelContracts2.V1.Projects.Members.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Members.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Members.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Members.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.Traces.Session.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Projects.Traces.Session.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Traces.List.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Projects.Traces.List.route) }
            Self.record("VercelContracts2.V1.Projects.Avatar.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Avatar.Create.route) }
            Self.record("VercelContracts2.V1.Projects.Avatar.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Avatar.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.SharedConnectLinks.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.SharedConnectLinks.Update.route) }
            Self.record("VercelContracts2.V1.Projects.Domains.Move.route", expected: 4) { Benchmark.consume(VercelContracts2.V1.Projects.Domains.Move.route) }
            Self.record("VercelContracts2.V1.Projects.Env.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Env.Get.route) }
            Self.record("VercelContracts2.V1.Projects.Env.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Env.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Billing.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Billing.Get.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Config.Get.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Config.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Config.Update.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Config.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Config.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.ApproveStage.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.ApproveStage.Create.route)
            }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Start.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Start.Create.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Complete.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Complete.Create.route) }
            Self.record("VercelContracts2.V1.Projects.RollingRelease.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.RollingRelease.Get.route) }
            Self.record("VercelContracts2.V1.Projects.ProtectionBypass.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.ProtectionBypass.Update.route) }
            Self.record("VercelContracts2.V1.Projects.TrustedSources.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.TrustedSources.List.route) }
            Self.record("VercelContracts2.V1.Projects.TrustedSources.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.TrustedSources.Update.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Overrides.Sign.Create.route)
            }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.List.route", expected: 4) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Versions.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Replace.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Get.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Update.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Flags.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Flags.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Settings.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Settings.Get.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Settings.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Settings.Update.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Labels.Counts.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Labels.Counts.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Labels.Lookup.Create.route)
            }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Labels.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Labels.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Segments.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Segments.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Segments.Replace.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Segments.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Segments.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Segments.Get.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Segments.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Segments.Update.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Segments.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Segments.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Replace.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.SdkKeys.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Connections.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Connections.List.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Connections.Replace.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Connections.Replace.route) }
            Self.record("VercelContracts2.V1.Projects.FeatureFlags.Connections.Delete.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.FeatureFlags.Connections.Delete.route) }
            Self.record("VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Get.route", expected: 4) { Benchmark.consume(VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Get.route) }
            Self.record("VercelContracts2.V1.Projects.Routes.Generate.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Routes.Generate.Create.route) }
        }

        @Test
        func `Routes 2`() {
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
            Self.record("VercelContracts2.V1.Projects.Promote.Aliases.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Promote.Aliases.List.route) }
            Self.record("VercelContracts2.V1.Projects.Token.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Token.route) }
            Self.record("VercelContracts2.V1.Projects.Pause.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Pause.route) }
            Self.record("VercelContracts2.V1.Projects.Unpause.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Projects.Unpause.route) }
            Self.record("VercelContracts2.V1.Domains.Records.Update.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Domains.Records.Update.route) }
            Self.record("VercelContracts2.V1.Domains.ProjectDomains.List.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Domains.ProjectDomains.List.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Search.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Search.Create.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Availability.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Availability.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Availability.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Availability.Create.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Price.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Price.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Price.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Price.Create.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.AuthCode.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.AuthCode.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Buy.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Buy.Create.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Transfer.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Transfer.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Transfer.Create.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Transfer.Create.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.AutoRenew.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.AutoRenew.Update.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Nameservers.Update.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Nameservers.Update.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.ContactVerification.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.ContactVerification.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.BuyDomain.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.BuyDomain.route) }
            Self.record("VercelContracts2.V1.Registrar.Domains.Renew.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Domains.Renew.route) }
            Self.record("VercelContracts2.V1.Registrar.Tlds.Supported.List.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Tlds.Supported.List.route) }
            Self.record("VercelContracts2.V1.Registrar.Tlds.Price.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Tlds.Price.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Tlds.Get.route", expected: 3) { Benchmark.consume(VercelContracts2.V1.Registrar.Tlds.Get.route) }
            Self.record("VercelContracts2.V1.Registrar.Orders.Get.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Registrar.Orders.Get.route) }
            Self.record("VercelContracts2.V1.LogDrains.Get.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.LogDrains.Get.route) }
            Self.record("VercelContracts2.V1.LogDrains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.LogDrains.Delete.route) }
            Self.record("VercelContracts2.V1.LogDrains.List.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.LogDrains.List.route) }
            Self.record("VercelContracts2.V1.LogDrains.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.LogDrains.Create.route) }
            Self.record("VercelContracts2.V1.Drains.Test.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.Test.Create.route) }
            Self.record("VercelContracts2.V1.Drains.List.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.List.route) }
            Self.record("VercelContracts2.V1.Drains.Create.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.Create.route) }
            Self.record("VercelContracts2.V1.Drains.Get.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.Get.route) }
            Self.record("VercelContracts2.V1.Drains.Update.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.Update.route) }
            Self.record("VercelContracts2.V1.Drains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts2.V1.Drains.Delete.route) }
        }
    }
#endif

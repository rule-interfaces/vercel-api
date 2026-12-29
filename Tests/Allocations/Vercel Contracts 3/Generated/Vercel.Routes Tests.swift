#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts3.V1.Drives.Snapshots.Fork.route", expected: 4) { Benchmark.consume(VercelContracts3.V1.Drives.Snapshots.Fork.route) }
            Self.record("VercelContracts3.V1.Drives.Snapshots.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Snapshots.List.route) }
            Self.record("VercelContracts3.V1.Drives.Snapshots.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Snapshots.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Snapshots.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Snapshots.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Snapshots.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Snapshots.Delete.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Capabilities.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Capabilities.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Stat.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Stat.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.List.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.List.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Read.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Read.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Flush.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Flush.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Write.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Write.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Import.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Import.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Rm.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Rm.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Rename.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Rename.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Batch.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Batch.Create.route) }
            Self.record("VercelContracts3.V1.Drives.Fs.Export.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fs.Export.Get.route) }
            Self.record("VercelContracts3.V1.Drives.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Drives.List.route) }
            Self.record("VercelContracts3.V1.Drives.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Drives.Get.route) }
            Self.record("VercelContracts3.V1.Drives.Update.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Drives.Update.route) }
            Self.record("VercelContracts3.V1.Drives.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Drives.Delete.route) }
            Self.record("VercelContracts3.V1.Drives.Fork.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Drives.Fork.route) }
            Self.record("VercelContracts3.V1.EdgeCache.InvalidateByTags.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.EdgeCache.InvalidateByTags.Create.route) }
            Self.record("VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Create.route) }
            Self.record("VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Create.route) }
            Self.record("VercelContracts3.V1.EdgeCache.DangerouslyDeleteBySrcImages.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts3.V1.EdgeCache.DangerouslyDeleteBySrcImages.Create.route)
            }
            Self.record("VercelContracts3.V1.GlobalConfig.Items.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Items.List.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Items.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Items.Update.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Schema.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Schema.Get.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Schema.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Schema.Create.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Schema.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Schema.Delete.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Item.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Item.Get.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Tokens.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Tokens.List.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Tokens.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Tokens.Delete.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Token.GetEdgeConfigIdToken.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Token.GetEdgeConfigIdToken.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Token.GetEdgeConfigIdQuery.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Token.GetEdgeConfigIdQuery.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Token.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Token.Create.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Backups.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Backups.Get.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Backups.Restore.route", expected: 4) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Backups.Restore.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Backups.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Backups.List.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.List.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Create.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Get.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Replace.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Replace.route) }
            Self.record("VercelContracts3.V1.GlobalConfig.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.GlobalConfig.Delete.route) }
            Self.record("VercelContracts3.V1.Env.Unlink.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Env.Unlink.Update.route) }
            Self.record("VercelContracts3.V1.Env.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Env.List.route) }
            Self.record("VercelContracts3.V1.Env.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Env.Create.route) }
            Self.record("VercelContracts3.V1.Env.Update.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Env.Update.route) }
            Self.record("VercelContracts3.V1.Env.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Env.Delete.route) }
            Self.record("VercelContracts3.V1.Env.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Env.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts3.V1.Events.Types.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Events.Types.List.route) }
            Self.record("VercelContracts3.V1.Teams.FeatureFlags.Settings.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.FeatureFlags.Settings.Get.route) }
            Self.record("VercelContracts3.V1.Teams.FeatureFlags.Flags.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.FeatureFlags.Flags.List.route) }
            Self.record("VercelContracts3.V1.Teams.Request.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Request.Create.route) }
            Self.record("VercelContracts3.V1.Teams.Request.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Request.Get.route) }
            Self.record("VercelContracts3.V1.Teams.Members.Teams.Join.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Members.Teams.Join.Create.route) }
            Self.record("VercelContracts3.V1.Teams.Members.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Members.Update.route) }
            Self.record("VercelContracts3.V1.Teams.Members.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Members.Delete.route) }
            Self.record("VercelContracts3.V1.Teams.Invites.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Invites.Delete.route) }
            Self.record("VercelContracts3.V1.Teams.Microfrontends.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Microfrontends.Update.route) }
            Self.record("VercelContracts3.V1.Teams.Microfrontends.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Microfrontends.Delete.route) }
            Self.record("VercelContracts3.V1.Teams.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Teams.Create.route) }
            Self.record("VercelContracts3.V1.Teams.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Teams.Update.route) }
            Self.record("VercelContracts3.V1.Teams.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Teams.Delete.route) }
            Self.record("VercelContracts3.V1.Integrations.GitNamespaces.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.GitNamespaces.List.route) }
            Self.record("VercelContracts3.V1.Integrations.SearchRepo.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.SearchRepo.Get.route) }
            Self.record("VercelContracts3.V1.Integrations.Resources.Token.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Integrations.Resources.Token.route) }
            Self.record("VercelContracts3.V1.Integrations.Integration.Products.Plans.List.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Integrations.Integration.Products.Plans.List.route)
            }
            Self.record("VercelContracts3.V1.Integrations.Installations.Resources.Create.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Integrations.Installations.Resources.Create.route)
            }
            Self.record("VercelContracts3.V1.Integrations.Configurations.List.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.Configurations.List.route) }
            Self.record("VercelContracts3.V1.Integrations.Configuration.Resolve.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.Configuration.Resolve.Create.route) }
            Self.record("VercelContracts3.V1.Integrations.Configuration.Products.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Integrations.Configuration.Products.List.route) }
            Self.record("VercelContracts3.V1.Integrations.Configuration.Get.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.Configuration.Get.route) }
            Self.record("VercelContracts3.V1.Integrations.Configuration.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.Configuration.Delete.route) }
            Self.record("VercelContracts3.V1.Integrations.Sso.Token.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.Sso.Token.Create.route) }
            Self.record("VercelContracts3.V1.Integrations.LogDrains.Delete.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Integrations.LogDrains.Delete.route) }
            Self.record("VercelContracts3.V1.Installations.Account.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Account.Get.route) }
            Self.record("VercelContracts3.V1.Installations.Member.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Member.Get.route) }
            Self.record("VercelContracts3.V1.Installations.Credentials.Rotate.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Credentials.Rotate.Create.route) }
            Self.record("VercelContracts3.V1.Installations.Credentials.Revoke.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Credentials.Revoke.Create.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Secrets.Replace.route", expected: 4) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.Secrets.Replace.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.Items.Create.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.Items.Create.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.Items.Update.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.Items.Update.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.Items.Delete.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.Items.Delete.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Get.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Get.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Replace.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Replace.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Head.route", expected: 4) {
                Benchmark.consume(VercelContracts3.V1.Installations.Resources.Experimentation.GlobalConfig.Head.route)
            }
            Self.record("VercelContracts3.V1.Installations.Resources.List.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.List.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.Get.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Replace.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.Replace.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.Update.route) }
            Self.record("VercelContracts3.V1.Installations.Resources.Delete.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Resources.Delete.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Invoices.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Invoices.Create.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Invoices.Get.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Invoices.Get.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Invoices.Actions.route", expected: 4) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Invoices.Actions.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Finalize.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Finalize.Create.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Balance.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Balance.Create.route) }
            Self.record("VercelContracts3.V1.Installations.Billing.Submit.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Billing.Submit.route) }
            Self.record("VercelContracts3.V1.Installations.Products.Resources.Secrets.Replace.route", expected: 5) {
                Benchmark.consume(VercelContracts3.V1.Installations.Products.Resources.Secrets.Replace.route)
            }
            Self.record("VercelContracts3.V1.Installations.Update.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.Installations.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("VercelContracts3.V1.Installations.Create.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.Installations.Create.route) }
            Self.record("VercelContracts3.V1.ApiKeys.Quota.Update.route", expected: 3) { Benchmark.consume(VercelContracts3.V1.ApiKeys.Quota.Update.route) }
            Self.record("VercelContracts3.V1.ApiKeys.Create.route", expected: 2) { Benchmark.consume(VercelContracts3.V1.ApiKeys.Create.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_4

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts4.V1.Kms.Issuers.Sign.Message.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Sign.Message.Create.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Sign.Token.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Sign.Token.Create.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Keys.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Keys.Create.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Keys.Activate.route", expected: 4) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Keys.Activate.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Keys.Revoke.route", expected: 4) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Keys.Revoke.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Policies.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Policies.Create.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Policies.Update.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Policies.Update.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Policies.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Policies.Delete.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.List.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Create.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Get.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Update.route) }
            Self.record("VercelContracts4.V1.Kms.Issuers.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Kms.Issuers.Delete.route) }
            Self.record("VercelContracts4.V1.Microfrontends.Groups.Projects.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Microfrontends.Groups.Projects.List.route) }
            Self.record("VercelContracts4.V1.Microfrontends.Groups.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Microfrontends.Groups.List.route) }
            Self.record("VercelContracts4.V1.Microfrontends.Config.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Microfrontends.Config.Get.route) }
            Self.record("VercelContracts4.V1.Microfrontends.Projects.ProductionMfeConfig.Get.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Microfrontends.Projects.ProductionMfeConfig.Get.route)
            }
            Self.record("VercelContracts4.V1.Microfrontends.Group.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Microfrontends.Group.Create.route) }
            Self.record("VercelContracts4.V1.Organizations.Teams.Dsync.Replace.route", expected: 4) { Benchmark.consume(VercelContracts4.V1.Organizations.Teams.Dsync.Replace.route) }
            Self.record("VercelContracts4.V1.Organizations.Teams.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Teams.List.route) }
            Self.record("VercelContracts4.V1.Organizations.Teams.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Teams.Create.route) }
            Self.record("VercelContracts4.V1.Organizations.Teams.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Teams.Delete.route) }
            Self.record("VercelContracts4.V1.Organizations.Dsync.Groups.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Dsync.Groups.List.route) }
            Self.record("VercelContracts4.V1.Organizations.Dsync.Groups.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Dsync.Groups.Get.route) }
            Self.record("VercelContracts4.V1.Organizations.Dsync.Groups.Replace.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Dsync.Groups.Replace.route) }
            Self.record("VercelContracts4.V1.Organizations.Dsync.Groups.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Organizations.Dsync.Groups.Delete.route) }
            Self.record("VercelContracts4.V1.Organizations.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Organizations.List.route) }
            Self.record("VercelContracts4.V1.Organizations.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Organizations.Create.route) }
            Self.record("VercelContracts4.V1.Organizations.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Organizations.Get.route) }
            Self.record("VercelContracts4.V1.Organizations.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Organizations.Update.route) }
            Self.record("VercelContracts4.V1.Security.AttackMode.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.AttackMode.Create.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.GenerateRule.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.GenerateRule.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.Get.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.Replace.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.Update.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.GetConfigVersion.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.GetConfigVersion.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.Delete.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Config.Activate.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Config.Activate.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.List.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.Projects.List.route)
            }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.GetQuery.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.GetQuery.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.Replace.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateQuery.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateQuery.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.GetConfigVersion.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.GetConfigVersion.route)
            }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateConfigVersion.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateConfigVersion.route)
            }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.Delete.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.TeamConfig.Activate.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.TeamConfig.Activate.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.AttackStatus.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.AttackStatus.Get.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.List.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.Create.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts4.V1.Security.Firewall.Events.Summary.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Events.Summary.Get.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Events.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Events.List.route) }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Get.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Get.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Config.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Config.Get.route) }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Config.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Config.Replace.route) }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Inventory.Clear.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Inventory.Clear.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Inventory.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Inventory.Delete.route) }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.List.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.List.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.List.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.List.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Batch.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch.Create.route)
            }
            Self.record("VercelContracts4.V1.Security.PageIntegrity.Resources.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.PageIntegrity.Resources.List.route) }
            Self.record("VercelContracts4.V1.Storage.Stores.Integration.Direct.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Storage.Stores.Integration.Direct.Create.route) }
            Self.record("VercelContracts4.V1.User.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.User.Delete.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Images.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Images.List.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Images.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Images.Get.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Images.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Images.Delete.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Permissions.All.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Permissions.All.Delete.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Permissions.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Permissions.List.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Permissions.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Permissions.Create.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Permissions.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Permissions.Delete.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Tags.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Tags.List.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Tags.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Tags.Get.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.List.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Create.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Get.route) }
            Self.record("VercelContracts4.V1.Vcr.Repository.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Vcr.Repository.Delete.route) }
        }
    }
#endif

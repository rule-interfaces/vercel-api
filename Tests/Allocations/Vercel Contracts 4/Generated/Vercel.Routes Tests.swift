#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_4

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts4.V1.Perimeters.Versions.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Perimeters.Versions.List.route) }
            Self.record("VercelContracts4.V1.Perimeters.Versions.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Perimeters.Versions.Get.route) }
            Self.record("VercelContracts4.V1.Perimeters.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Perimeters.List.route) }
            Self.record("VercelContracts4.V1.Perimeters.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Perimeters.Create.route) }
            Self.record("VercelContracts4.V1.Perimeters.Rollback.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Perimeters.Rollback.route) }
            Self.record("VercelContracts4.V1.Perimeters.Rename.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Perimeters.Rename.route) }
            Self.record("VercelContracts4.V1.Perimeters.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Perimeters.Get.route) }
            Self.record("VercelContracts4.V1.Perimeters.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Perimeters.Replace.route) }
            Self.record("VercelContracts4.V1.Perimeters.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Perimeters.Delete.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Schema.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Schema.Get.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Attributes.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Attributes.List.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Metadata.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Metadata.Get.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Metadata.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Metadata.Replace.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Metadata.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Metadata.Delete.route) }
            Self.record("VercelContracts4.V1.Observability.Metrics.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Observability.Metrics.Create.route) }
            Self.record("VercelContracts4.V1.Observability.Manage.Configuration.Projects.List.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Observability.Manage.Configuration.Projects.List.route)
            }
            Self.record("VercelContracts4.V1.Observability.Manage.Configuration.Projects.Replace.route", expected: 2) {
                Benchmark.consume(VercelContracts4.V1.Observability.Manage.Configuration.Projects.Replace.route)
            }
            Self.record("VercelContracts4.V1.AccessGroups.Members.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Members.List.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Projects.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Projects.List.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Projects.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Projects.Create.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Projects.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Projects.Get.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Projects.Update.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Projects.Update.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Projects.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Projects.Delete.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Get.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Update.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Delete.route) }
            Self.record("VercelContracts4.V1.AccessGroups.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AccessGroups.List.route) }
            Self.record("VercelContracts4.V1.AccessGroups.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AccessGroups.Create.route) }
            Self.record("VercelContracts4.V1.AiGateway.Routers.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.AiGateway.Routers.List.route) }
            Self.record("VercelContracts4.V1.Billing.Charges.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Billing.Charges.List.route) }
            Self.record("VercelContracts4.V1.Billing.Buy.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Billing.Buy.Create.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Restore.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Restore.Create.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Versions.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Versions.List.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Versions.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Versions.Create.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.List.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Replace.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Replace.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Update.route) }
            Self.record("VercelContracts4.V1.BulkRedirects.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.BulkRedirects.Delete.route) }
            Self.record("VercelContracts4.V1.Deployments.Checks.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Deployments.Checks.List.route) }
            Self.record("VercelContracts4.V1.Deployments.Checks.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Deployments.Checks.Create.route) }
            Self.record("VercelContracts4.V1.Deployments.Checks.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Deployments.Checks.Get.route) }
            Self.record("VercelContracts4.V1.Deployments.Checks.Update.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Deployments.Checks.Update.route) }
            Self.record("VercelContracts4.V1.Deployments.Checks.Rerequest.route", expected: 4) { Benchmark.consume(VercelContracts4.V1.Deployments.Checks.Rerequest.route) }
            Self.record("VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Update.route", expected: 5) {
                Benchmark.consume(VercelContracts4.V1.Deployments.Integrations.Resources.Actions.Update.route)
            }
            Self.record("VercelContracts4.V1.Deployments.FeatureFlags.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Deployments.FeatureFlags.List.route) }
            Self.record("VercelContracts4.V1.Connect.Networks.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Networks.List.route) }
            Self.record("VercelContracts4.V1.Connect.Networks.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Networks.Create.route) }
            Self.record("VercelContracts4.V1.Connect.Networks.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Networks.Get.route) }
            Self.record("VercelContracts4.V1.Connect.Networks.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Networks.Update.route) }
            Self.record("VercelContracts4.V1.Connect.Networks.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Networks.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts4.V1.Connect.Connectors.TriggerDestinations.Update.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Connect.Connectors.TriggerDestinations.Update.route)
            }
            Self.record("VercelContracts4.V1.Connect.Connectors.Managed.Eject.Create.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Managed.Eject.Create.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Projects.Environments.Delete.route", expected: 4) {
                Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Projects.Environments.Delete.route)
            }
            Self.record("VercelContracts4.V1.Connect.Connectors.Projects.Get.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Projects.Get.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Projects.Update.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Projects.Update.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Projects.Delete.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Projects.Delete.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Get.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Delete.route) }
            Self.record("VercelContracts4.V1.Connect.Connectors.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Connectors.Create.route) }
            Self.record("VercelContracts4.V1.Connect.Token.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Token.Update.route) }
            Self.record("VercelContracts4.V1.Connect.Authorize.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Connect.Authorize.Update.route) }
            Self.record("VercelContracts4.V1.Networking.Privatelink.Endpoints.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Networking.Privatelink.Endpoints.List.route) }
            Self.record("VercelContracts4.V1.Networking.Privatelink.Endpoints.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Networking.Privatelink.Endpoints.Create.route) }
            Self.record("VercelContracts4.V1.Networking.Privatelink.Endpoints.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Networking.Privatelink.Endpoints.Get.route) }
            Self.record("VercelContracts4.V1.Networking.Privatelink.Endpoints.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Networking.Privatelink.Endpoints.Update.route) }
            Self.record("VercelContracts4.V1.Networking.Privatelink.Endpoints.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Networking.Privatelink.Endpoints.Delete.route) }
            Self.record("VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.List.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.List.route)
            }
            Self.record("VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Create.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Create.route)
            }
            Self.record("VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Get.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Get.route)
            }
            Self.record("VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Update.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Update.route)
            }
            Self.record("VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Delete.route", expected: 3) {
                Benchmark.consume(VercelContracts4.V1.Networking.Networks.Privatelink.Endpoints.Delete.route)
            }
            Self.record("VercelContracts4.V1.Domains.Records.Update.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Domains.Records.Update.route) }
            Self.record("VercelContracts4.V1.Domains.ProjectDomains.List.route", expected: 3) { Benchmark.consume(VercelContracts4.V1.Domains.ProjectDomains.List.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.AttackStatus.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.AttackStatus.Get.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.List.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.Create.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.Create.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Bypass.Delete.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Bypass.Delete.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Events.Summary.Get.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Events.Summary.Get.route) }
            Self.record("VercelContracts4.V1.Security.Firewall.Events.List.route", expected: 2) { Benchmark.consume(VercelContracts4.V1.Security.Firewall.Events.List.route) }
        }
    }
#endif

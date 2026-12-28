import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Configurations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var configurations: Vercel.Path.V1.Integrations.Configurations { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Configurations {
    public func list(
        view: VercelContracts6.V1.Integrations.Configurations.Request.ListQuery.View,
        installationType: VercelContracts6.V1.Integrations.Configurations.Request.ListQuery.InstallationType? = nil,
        integrationIdOrSlug: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Configurations.Reply.List {
        try await self.contract.v1.integrations.configurations.list(
            VercelContracts6.V1.Integrations.Configurations.Request.ListQuery(view: view, installationType: installationType, integrationIdOrSlug: integrationIdOrSlug, teamId: teamId, slug: slug)
        )
    }
}

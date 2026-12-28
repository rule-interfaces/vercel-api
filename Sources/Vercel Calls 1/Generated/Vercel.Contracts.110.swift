import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct ConfigurationStep: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func configuration(_ id: String) -> Vercel.Path.V1.Integrations.ConfigurationStep { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Integrations.ConfigurationStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Configuration.Reply.Get {
        try await self.contract.v1.integrations.configuration.get(id: self.id, VercelContracts6.V1.Integrations.Configuration.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.integrations.configuration.delete(id: self.id, VercelContracts6.V1.Integrations.Configuration.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

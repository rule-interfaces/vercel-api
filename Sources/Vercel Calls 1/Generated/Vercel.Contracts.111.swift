import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations.ConfigurationStep {
    public struct Products: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1.Integrations.ConfigurationStep {
    public var products: Vercel.Path.V1.Integrations.ConfigurationStep.Products { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Integrations.ConfigurationStep.Products {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Configuration.Products.Reply.List {
        try await self.contract.v1.integrations.configuration.products.list(id: self.id, VercelContracts6.V1.Integrations.Configuration.Products.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

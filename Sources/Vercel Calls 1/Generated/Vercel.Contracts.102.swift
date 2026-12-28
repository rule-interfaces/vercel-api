import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let resource: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func resource(_ resource: String) -> Vercel.Path.V1.Integrations.Resource { .init(contract: contract, resource: resource) }
}

extension Vercel.Path.V1.Integrations.Resource {
    public func token(
        _ query: VercelContracts6.V1.Integrations.Resources.Request.TokenQuery,
        _ request: VercelContracts6.V1.Integrations.Resources.Request.Token
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Resources.Reply.Token {
        try await self.contract.v1.integrations.resources.token(resource: self.resource, query, request)
    }
}

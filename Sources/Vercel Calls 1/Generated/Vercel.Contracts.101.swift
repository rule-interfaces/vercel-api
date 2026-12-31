public import Vercel_Contracts_3
import Vercel_Contracts_7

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
        role: String? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        claims: [String: String]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Resources.Reply.Token {
        try await self.contract.v1.integrations.resources.token(
            resource: self.resource,
            VercelContracts3.V1.Integrations.Resources.Request.TokenQuery(role: role, teamId: teamId, slug: slug),
            VercelContracts3.V1.Integrations.Resources.Request.Token(claims: claims)
        )
    }
}

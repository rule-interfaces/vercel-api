import Vercel_Contracts_20
import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.AiGateway {
    public struct Routers: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.AiGateway {
    public var routers: Vercel.Path.V1.AiGateway.Routers { .init(contract: contract) }
}

extension Vercel.Path.V1.AiGateway.Routers {
    public func list(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.AiGatewayRouterList {
        try await self.contract.v1.aiGateway.routers.list(VercelContracts4.V1.AiGateway.Routers.Request.ListQuery(ownerId: ownerId, teamId: teamId, slug: slug))
    }
}

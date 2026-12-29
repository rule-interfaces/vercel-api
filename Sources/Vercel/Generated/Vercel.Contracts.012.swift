import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1 {
    public struct AiGateway: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var aiGateway: Vercel.Path.V1.AiGateway { .init(contract: contract) }
}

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
        try await self.contract.v1.aiGateway.routers.list(VercelContracts1.V1.AiGateway.Routers.Request.ListQuery(ownerId: ownerId, teamId: teamId, slug: slug))
    }
}

public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1 {
    public struct GlobalConfig: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var globalConfig: Vercel.Path.V1.GlobalConfig { .init(contract: contract) }
}

extension Vercel.Path.V1.GlobalConfig {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [Vercel.GetEdgeConfigsReply] {
        try await self.contract.v1.globalConfig.list(VercelContracts3.V1.GlobalConfig.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts3.V1.GlobalConfig.Request.CreateQuery,
        _ request: VercelContracts3.V1.GlobalConfig.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.GetEdgeConfigsReply {
        try await self.contract.v1.globalConfig.create(query, request)
    }
}

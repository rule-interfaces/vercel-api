public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.AiGateway.VirtualModelConfigs {
    public struct List: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway.VirtualModelConfigs {
    public var list: Vercel.Path.AiGateway.VirtualModelConfigs.List { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.VirtualModelConfigs.List {
    public func get(
        ownerId: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        includeArchived: VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery.IncludeArchived? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfigList {
        try await self.contract.aiGateway.virtualModelConfigs.list.get(
            VercelContracts5.AiGateway.VirtualModelConfigs.List.Request.GetQuery(ownerId: ownerId, limit: limit, cursor: cursor, includeArchived: includeArchived, teamId: teamId, slug: slug)
        )
    }
}

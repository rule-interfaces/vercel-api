public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.AiGateway {
    public struct VirtualModelConfigs: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway {
    public var virtualModelConfigs: Vercel.Path.AiGateway.VirtualModelConfigs { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.VirtualModelConfigs {
    public func get(
        ownerId: String? = nil,
        virtualModelSlug: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.VirtualModelConfigs.Reply.GetQuery {
        try await self.contract.aiGateway.virtualModelConfigs.get(
            VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetQuery(ownerId: ownerId, virtualModelSlug: virtualModelSlug, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.CreateQuery,
        _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.create(query, request)
    }

    public func update(
        _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery2,
        _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateQuery
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.update(query, request)
    }

    public func delete(
        virtualModelSlug: String,
        ownerId: String? = nil,
        updatedBy: String? = nil,
        actingIp: String? = nil,
        actingUserAgent: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.virtualModelConfigs.delete(
            VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteQuery(
                virtualModelSlug: virtualModelSlug,
                ownerId: ownerId,
                updatedBy: updatedBy,
                actingIp: actingIp,
                actingUserAgent: actingUserAgent,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

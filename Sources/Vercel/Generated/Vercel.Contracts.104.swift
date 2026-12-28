public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.AiGateway {
    public struct VirtualModelConfig: Sendable {
        package let contract: VercelContracts.API
        package let vmcSlug: String
    }
}

extension Vercel.Path.AiGateway {
    public func virtualModelConfig(_ vmcSlug: String) -> Vercel.Path.AiGateway.VirtualModelConfig { .init(contract: contract, vmcSlug: vmcSlug) }
}

extension Vercel.Path.AiGateway.VirtualModelConfig {
    public func get(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.get(
            vmcSlug: self.vmcSlug,
            VercelContracts10.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery(ownerId: ownerId, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery,
        _ request: VercelContracts10.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.update(vmcSlug: self.vmcSlug, query, request)
    }

    public func delete(
        ownerId: String? = nil,
        updatedBy: String? = nil,
        actingIp: String? = nil,
        actingUserAgent: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.virtualModelConfigs.delete(
            vmcSlug: self.vmcSlug,
            VercelContracts10.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery(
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

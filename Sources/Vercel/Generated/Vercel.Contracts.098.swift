public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_2
public import Vercel_Types_3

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
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetVmcSlugQuery(ownerId: ownerId, teamId: teamId, slug: slug)
        )
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        displayName: String? = nil,
        description: String? = nil,
        status: String? = nil,
        modelSlug: String? = nil,
        models: [Vercel.Models]? = nil,
        providerOrder: [String]? = nil,
        providerOnly: [String]? = nil,
        observabilityTags: [String]? = nil,
        deleted: Bool? = nil,
        providerOptions: [String: JSON]? = nil,
        byokCredentialIds: [String]? = nil,
        inferenceRegion: Vercel.InferenceRegion? = nil,
        sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Sort? = nil,
        has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Has]? = nil,
        caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.Caching? = nil,
        serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug.ServiceTier? = nil,
        providerTimeouts: Vercel.ProviderTimeouts? = nil,
        zeroDataRetention: Bool? = nil,
        hipaaCompliant: Bool? = nil,
        disallowPromptTraining: Bool? = nil,
        speed: String? = nil,
        allowFallbackFromFast: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.update(
            vmcSlug: self.vmcSlug,
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlugQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateVmcSlug(
                displayName: displayName,
                description: description,
                status: status,
                modelSlug: modelSlug,
                models: models,
                providerOrder: providerOrder,
                providerOnly: providerOnly,
                observabilityTags: observabilityTags,
                deleted: deleted,
                providerOptions: providerOptions,
                byokCredentialIds: byokCredentialIds,
                inferenceRegion: inferenceRegion,
                sort: sort,
                has: has,
                caching: caching,
                serviceTier: serviceTier,
                providerTimeouts: providerTimeouts,
                zeroDataRetention: zeroDataRetention,
                hipaaCompliant: hipaaCompliant,
                disallowPromptTraining: disallowPromptTraining,
                speed: speed,
                allowFallbackFromFast: allowFallbackFromFast
            )
        )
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
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteVmcSlugQuery(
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

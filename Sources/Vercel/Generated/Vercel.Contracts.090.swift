public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_2
public import Vercel_Types_3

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
    ) async throws(Vercel.Failure) -> VercelContracts5.AiGateway.VirtualModelConfigs.Reply.GetQuery {
        try await self.contract.aiGateway.virtualModelConfigs.get(
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.GetQuery(ownerId: ownerId, virtualModelSlug: virtualModelSlug, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }

    public func create(
        virtualModelSlug: String,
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
        providerOptions: [String: JSON]? = nil,
        byokCredentialIds: [String]? = nil,
        inferenceRegion: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.InferenceRegion? = nil,
        sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Sort? = nil,
        has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Has]? = nil,
        caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.Caching? = nil,
        serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ServiceTier? = nil,
        providerTimeouts: VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create.ProviderTimeouts? = nil,
        zeroDataRetention: Bool? = nil,
        hipaaCompliant: Bool? = nil,
        disallowPromptTraining: Bool? = nil,
        speed: String? = nil,
        allowFallbackFromFast: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.create(
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.Create(
                virtualModelSlug: virtualModelSlug,
                displayName: displayName,
                description: description,
                status: status,
                modelSlug: modelSlug,
                models: models,
                providerOrder: providerOrder,
                providerOnly: providerOnly,
                observabilityTags: observabilityTags,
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

    public func update(
        virtualModelSlug: String,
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
        sort: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Sort? = nil,
        has: [VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Has]? = nil,
        caching: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.Caching? = nil,
        serviceTier: VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery.ServiceTier? = nil,
        providerTimeouts: Vercel.ProviderTimeouts? = nil,
        zeroDataRetention: Bool? = nil,
        hipaaCompliant: Bool? = nil,
        disallowPromptTraining: Bool? = nil,
        speed: String? = nil,
        allowFallbackFromFast: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.AiGatewayVirtualModelConfig {
        try await self.contract.aiGateway.virtualModelConfigs.update(
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery2(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.UpdateQuery(
                virtualModelSlug: virtualModelSlug,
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
        virtualModelSlug: String,
        ownerId: String? = nil,
        updatedBy: String? = nil,
        actingIp: String? = nil,
        actingUserAgent: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.virtualModelConfigs.delete(
            VercelContracts5.AiGateway.VirtualModelConfigs.Request.DeleteQuery(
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

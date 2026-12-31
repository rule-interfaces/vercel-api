public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel.Path.AiGateway {
    public struct ByokCredentials: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway {
    public var byokCredentials: Vercel.Path.AiGateway.ByokCredentials { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.ByokCredentials {
    public func create(
        providerSlug: String,
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        ownerId: String? = nil,
        active: Bool? = nil,
        zeroDataRetention: Bool? = nil,
        userId: String? = nil,
        mappings: [Vercel.Mappings]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply {
        try await self.contract.aiGateway.byokCredentials.create(
            VercelContracts5.AiGateway.ByokCredentials.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.ByokCredentials.Request.Create(
                providerSlug: providerSlug,
                name: name,
                ownerId: ownerId,
                active: active,
                zeroDataRetention: zeroDataRetention,
                userId: userId,
                mappings: mappings
            )
        )
    }
}

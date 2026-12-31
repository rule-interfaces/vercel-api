public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_1

extension Vercel.Path.AiGateway {
    public struct ByokCredential: Sendable {
        package let contract: VercelContracts.API
        package let credentialId: String
    }
}

extension Vercel.Path.AiGateway {
    public func byokCredential(_ credentialId: String) -> Vercel.Path.AiGateway.ByokCredential { .init(contract: contract, credentialId: credentialId) }
}

extension Vercel.Path.AiGateway.ByokCredential {
    public func get(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply {
        try await self.contract.aiGateway.byokCredentials.get(
            credentialId: self.credentialId,
            VercelContracts5.AiGateway.ByokCredentials.Request.GetQuery(ownerId: ownerId, teamId: teamId, slug: slug)
        )
    }

    public func update(
        ownerId: String? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        active: Bool? = nil,
        zeroDataRetention: Bool? = nil,
        userId: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply {
        try await self.contract.aiGateway.byokCredentials.update(
            credentialId: self.credentialId,
            VercelContracts5.AiGateway.ByokCredentials.Request.UpdateQuery(ownerId: ownerId, teamId: teamId, slug: slug),
            VercelContracts5.AiGateway.ByokCredentials.Request.Update(name: name, active: active, zeroDataRetention: zeroDataRetention, userId: userId)
        )
    }

    public func delete(ownerId: String? = nil, userId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.byokCredentials.delete(
            credentialId: self.credentialId,
            VercelContracts5.AiGateway.ByokCredentials.Request.DeleteQuery(ownerId: ownerId, userId: userId, teamId: teamId, slug: slug)
        )
    }
}

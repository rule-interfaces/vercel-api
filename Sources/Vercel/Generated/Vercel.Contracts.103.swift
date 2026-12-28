public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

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
    public func get(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Get {
        try await self.contract.aiGateway.byokCredentials.get(
            credentialId: self.credentialId,
            VercelContracts10.AiGateway.ByokCredentials.Request.GetQuery(ownerId: ownerId, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts10.AiGateway.ByokCredentials.Request.UpdateQuery,
        _ request: VercelContracts10.AiGateway.ByokCredentials.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Update {
        try await self.contract.aiGateway.byokCredentials.update(credentialId: self.credentialId, query, request)
    }

    public func delete(ownerId: String? = nil, userId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.aiGateway.byokCredentials.delete(
            credentialId: self.credentialId,
            VercelContracts10.AiGateway.ByokCredentials.Request.DeleteQuery(ownerId: ownerId, userId: userId, teamId: teamId, slug: slug)
        )
    }
}

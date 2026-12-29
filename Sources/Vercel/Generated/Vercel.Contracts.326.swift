public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_1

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
        _ query: VercelContracts5.AiGateway.ByokCredentials.Request.CreateQuery,
        _ request: VercelContracts5.AiGateway.ByokCredentials.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply {
        try await self.contract.aiGateway.byokCredentials.create(query, request)
    }
}

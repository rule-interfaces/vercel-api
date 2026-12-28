public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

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
        _ query: VercelContracts10.AiGateway.ByokCredentials.Request.CreateQuery,
        _ request: VercelContracts10.AiGateway.ByokCredentials.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Create {
        try await self.contract.aiGateway.byokCredentials.create(query, request)
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3.User {
    public struct Tokens: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3.User {
    public var tokens: Vercel.Path.V3.User.Tokens { .init(contract: contract) }
}

extension Vercel.Path.V3.User.Tokens {
    public func create(
        _ query: VercelContracts11.V3.User.Tokens.Request.CreateQuery,
        _ request: VercelContracts11.V3.User.Tokens.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.User.Tokens.Reply.Create {
        try await self.contract.v3.user.tokens.create(query, request)
    }
}

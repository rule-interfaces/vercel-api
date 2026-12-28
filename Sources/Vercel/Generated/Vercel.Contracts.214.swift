public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V6.User {
    public struct Tokens: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V6.User {
    public var tokens: Vercel.Path.V6.User.Tokens { .init(contract: contract) }
}

extension Vercel.Path.V6.User.Tokens {
    public func list(
        kind: VercelContracts11.V6.User.Tokens.Request.ListQuery.Kind? = nil,
        status: VercelContracts11.V6.User.Tokens.Request.ListQuery.Status? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V6.User.Tokens.Reply.List {
        try await self.contract.v6.user.tokens.list(VercelContracts11.V6.User.Tokens.Request.ListQuery(kind: kind, status: status))
    }
}

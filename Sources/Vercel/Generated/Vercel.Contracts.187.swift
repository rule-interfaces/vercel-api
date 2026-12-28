public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3.User {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
        package let tokenId: String
    }
}

extension Vercel.Path.V3.User {
    public func token(_ tokenId: String) -> Vercel.Path.V3.User.Token { .init(contract: contract, tokenId: tokenId) }
}

extension Vercel.Path.V3.User.Token {
    public func delete(
        reason: String? = nil,
        logoutSource: VercelContracts11.V3.User.Tokens.Request.DeleteQuery.LogoutSource? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.User.Tokens.Reply.Delete {
        try await self.contract.v3.user.tokens.delete(tokenId: self.tokenId, VercelContracts11.V3.User.Tokens.Request.DeleteQuery(reason: reason, logoutSource: logoutSource))
    }
}

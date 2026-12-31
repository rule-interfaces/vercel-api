public import Vercel_Calls_1
public import Vercel_Contracts_6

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
        logoutSource: VercelContracts6.V3.User.Tokens.Request.DeleteQuery.LogoutSource? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V3.User.Tokens.Reply.Delete {
        try await self.contract.v3.user.tokens.delete(tokenId: self.tokenId, VercelContracts6.V3.User.Tokens.Request.DeleteQuery(reason: reason, logoutSource: logoutSource))
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V5.User {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
        package let tokenId: String
    }
}

extension Vercel.Path.V5.User {
    public func token(_ tokenId: String) -> Vercel.Path.V5.User.Token { .init(contract: contract, tokenId: tokenId) }
}

extension Vercel.Path.V5.User.Token {
    public func get() async throws(Vercel.Failure) -> VercelContracts11.V5.User.Tokens.Reply.Get { try await self.contract.v5.user.tokens.get(tokenId: self.tokenId) }
}

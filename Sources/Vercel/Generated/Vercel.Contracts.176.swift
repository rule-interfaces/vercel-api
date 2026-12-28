public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_18
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Alias: Sendable {
        package let contract: VercelContracts.API
        package let aliasId: String
    }
}

extension Vercel.Path.V2 {
    public func alias(_ aliasId: String) -> Vercel.Path.V2.Alias { .init(contract: contract, aliasId: aliasId) }
}

extension Vercel.Path.V2.Alias {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V2.Aliases.Reply.Delete {
        try await self.contract.v2.aliases.delete(aliasId: self.aliasId, VercelContracts10.V2.Aliases.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9 {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V9 {
    public func domain(_ domain: String) -> Vercel.Path.V9.Domain { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V9.Domain {
    public func claim(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Domains.Reply.Claim {
        try await self.contract.v9.domains.claim(domain: self.domain, VercelContracts10.V9.Domains.Request.ClaimQuery(teamId: teamId, slug: slug))
    }
}

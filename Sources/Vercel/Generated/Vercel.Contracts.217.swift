public import Vercel_Calls_1
import Vercel_Contracts_6
public import Vercel_Types_4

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
    public func claim(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ClaimDomainOwnershipReply {
        try await self.contract.v9.domains.claim(domain: self.domain, VercelContracts6.V9.Domains.Request.ClaimQuery(teamId: teamId, slug: slug))
    }
}

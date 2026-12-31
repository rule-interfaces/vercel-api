public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V5 {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V5 {
    public func domain(_ domain: String) -> Vercel.Path.V5.Domain { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V5.Domain {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V5.Domains.Reply.Get {
        try await self.contract.v5.domains.get(domain: self.domain, VercelContracts6.V5.Domains.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

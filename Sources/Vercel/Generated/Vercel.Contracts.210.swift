public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V6 {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V6 {
    public func domain(_ domain: String) -> Vercel.Path.V6.Domain { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V6.Domain {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V6.Domains.Reply.Delete {
        try await self.contract.v6.domains.delete(domain: self.domain, VercelContracts6.V6.Domains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

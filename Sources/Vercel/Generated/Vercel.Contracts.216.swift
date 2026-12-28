public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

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
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts11.V6.Domains.Reply.Delete {
        try await self.contract.v6.domains.delete(domain: self.domain, VercelContracts11.V6.Domains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

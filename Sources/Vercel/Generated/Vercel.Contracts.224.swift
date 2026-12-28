public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9.Domain {
    public struct Verification: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V9.Domain {
    public var verification: Vercel.Path.V9.Domain.Verification { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V9.Domain.Verification {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Domains.Verification.Reply.Get {
        try await self.contract.v9.domains.verification.get(domain: self.domain, VercelContracts10.V9.Domains.Verification.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

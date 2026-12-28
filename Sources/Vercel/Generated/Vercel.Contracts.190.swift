public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3 {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V3 {
    public func domain(_ domain: String) -> Vercel.Path.V3.Domain { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V3.Domain {
    public func update(
        _ query: VercelContracts11.V3.Domains.Request.UpdateQuery,
        _ request: VercelContracts11.V3.Domains.Request.UpdateBody
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Domains.Reply.Update {
        try await self.contract.v3.domains.update(domain: self.domain, query, request)
    }
}

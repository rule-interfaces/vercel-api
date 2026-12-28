public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V5 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V5 {
    public var domains: Vercel.Path.V5.Domains { .init(contract: contract) }
}

extension Vercel.Path.V5.Domains {
    public func list(
        limit: Double? = nil,
        since: Double? = nil,
        until: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V5.Domains.Reply.List {
        try await self.contract.v5.domains.list(VercelContracts11.V5.Domains.Request.ListQuery(limit: limit, since: since, until: until, teamId: teamId, slug: slug))
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V5.Domain {
    public struct Records: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V5.Domain {
    public var records: Vercel.Path.V5.Domain.Records { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V5.Domain.Records {
    public func list(
        limit: String? = nil,
        since: String? = nil,
        until: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V5.Domains.Records.Reply.List {
        try await self.contract.v5.domains.records.list(
            domain: self.domain,
            VercelContracts6.V5.Domains.Records.Request.ListQuery(limit: limit, since: since, until: until, teamId: teamId, slug: slug)
        )
    }
}

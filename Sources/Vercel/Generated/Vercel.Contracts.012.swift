public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Domain {
    public struct ProjectDomains: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Domain {
    public var projectDomains: Vercel.Path.V1.Domain.ProjectDomains { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Domain.ProjectDomains {
    public func list(
        limit: Double? = nil,
        since: Double? = nil,
        until: Double? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Domains.ProjectDomains.Reply.List {
        try await self.contract.v1.domains.projectDomains.list(
            domain: self.domain,
            VercelContracts4.V1.Domains.ProjectDomains.Request.ListQuery(limit: limit, since: since, until: until, teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Query.WebAnalytics.Visits {
    public struct Aggregate: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query.WebAnalytics.Visits {
    public var aggregate: Vercel.Path.V1.Query.WebAnalytics.Visits.Aggregate { .init(contract: contract) }
}

extension Vercel.Path.V1.Query.WebAnalytics.Visits.Aggregate {
    public func get(
        projectId: String,
        by: [VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.By],
        since: VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.Since,
        until: VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.Until,
        limit: Int64? = nil,
        filter: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate.Reply.Get {
        try await self.contract.v1.query.webAnalytics.visits.aggregate.get(
            VercelContracts5.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery(projectId: projectId, by: by, since: since, until: until, limit: limit, filter: filter, teamId: teamId, slug: slug)
        )
    }
}

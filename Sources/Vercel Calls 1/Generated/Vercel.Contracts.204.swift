import Vercel_Contracts_20
public import Vercel_Contracts_8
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
        by: [VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.By],
        since: VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.Since,
        until: VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery.Until,
        limit: Int64? = nil,
        filter: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Reply.Get {
        try await self.contract.v1.query.webAnalytics.visits.aggregate.get(
            VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Request.GetQuery(projectId: projectId, by: by, since: since, until: until, limit: limit, filter: filter, teamId: teamId, slug: slug)
        )
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Query.WebAnalytics.Events {
    public struct Aggregate: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query.WebAnalytics.Events {
    public var aggregate: Vercel.Path.V1.Query.WebAnalytics.Events.Aggregate { .init(contract: contract) }
}

extension Vercel.Path.V1.Query.WebAnalytics.Events.Aggregate {
    public func get(
        projectId: String,
        by: [VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.By],
        since: VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Since,
        until: VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery.Until,
        limit: Int64? = nil,
        filter: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Reply.Get {
        try await self.contract.v1.query.webAnalytics.events.aggregate.get(
            VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Request.GetQuery(projectId: projectId, by: by, since: since, until: until, limit: limit, filter: filter, teamId: teamId, slug: slug)
        )
    }
}

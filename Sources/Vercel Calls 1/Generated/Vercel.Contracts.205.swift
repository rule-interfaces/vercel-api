import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Query.WebAnalytics.Visits {
    public struct Count: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query.WebAnalytics.Visits {
    public var count: Vercel.Path.V1.Query.WebAnalytics.Visits.Count { .init(contract: contract) }
}

extension Vercel.Path.V1.Query.WebAnalytics.Visits.Count {
    public func get(
        projectId: String,
        since: VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Request.GetQuery.Since? = nil,
        until: VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Request.GetQuery.Until? = nil,
        filter: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Reply.Get {
        try await self.contract.v1.query.webAnalytics.visits.count.get(
            VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Request.GetQuery(projectId: projectId, since: since, until: until, filter: filter, teamId: teamId, slug: slug)
        )
    }
}

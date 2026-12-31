public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Observability {
    public struct Query: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Observability {
    public var query: Vercel.Path.V2.Observability.Query { .init(contract: contract) }
}

extension Vercel.Path.V2.Observability.Query {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        metric: String,
        scope: JSON,
        teamId: String? = nil,
        slug: String? = nil,
        aggregation: String? = nil,
        groupBy: [String]? = nil,
        filter: String? = nil,
        limit: Double? = nil,
        orderBy: String? = nil,
        orderDirection: VercelContracts5.V2.Observability.Query.Request.Create.OrderDirection? = nil,
        granularity: JSON? = nil,
        startTime: String? = nil,
        endTime: String? = nil,
        bucketTimezone: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.observability.query.create(
            VercelContracts5.V2.Observability.Query.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Observability.Query.Request.Create(
                metric: metric,
                scope: scope,
                aggregation: aggregation,
                groupBy: groupBy,
                filter: filter,
                limit: limit,
                orderBy: orderBy,
                orderDirection: orderDirection,
                granularity: granularity,
                startTime: startTime,
                endTime: endTime,
                bucketTimezone: bucketTimezone,
                additional: additional
            )
        )
    }
}

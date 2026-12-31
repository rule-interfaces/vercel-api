public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V1.Observability {
    public struct Metrics: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability {
    public var metrics: Vercel.Path.V1.Observability.Metrics { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Metrics {
    public func create(
        teamId: String,
        metrics: [String: VercelContracts1.V1.Observability.Metrics.Request.Create.Metrics],
        scope: VercelContracts1.V1.Observability.Metrics.Request.Create.Scope,
        timeRange: Vercel.TimeRange,
        bucketSeconds: Double? = nil,
        calendarBucket: VercelContracts1.V1.Observability.Metrics.Request.Create.CalendarBucket? = nil,
        groupBy: [String]? = nil,
        filter: String? = nil,
        formulas: [String: String]? = nil,
        outputs: [String]? = nil,
        rowLimit: Double? = nil,
        orderBy: [Vercel.OrderBy]? = nil,
        rowLimitPerGroup: VercelContracts1.V1.Observability.Metrics.Request.Create.RowLimitPerGroup? = nil,
        seriesSelection: VercelContracts1.V1.Observability.Metrics.Request.Create.SeriesSelection? = nil,
        cursor: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Reply.Create {
        try await self.contract.v1.observability.metrics.create(
            VercelContracts1.V1.Observability.Metrics.Request.CreateQuery(teamId: teamId),
            VercelContracts1.V1.Observability.Metrics.Request.Create(
                metrics: metrics,
                scope: scope,
                timeRange: timeRange,
                bucketSeconds: bucketSeconds,
                calendarBucket: calendarBucket,
                groupBy: groupBy,
                filter: filter,
                formulas: formulas,
                outputs: outputs,
                rowLimit: rowLimit,
                orderBy: orderBy,
                rowLimitPerGroup: rowLimitPerGroup,
                seriesSelection: seriesSelection,
                cursor: cursor
            )
        )
    }
}

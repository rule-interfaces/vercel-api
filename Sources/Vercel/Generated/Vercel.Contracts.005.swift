public import Coder
public import IETF_RFC_3339
public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Observability.Metrics {
    public struct Schema: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Metrics {
    public var schema: Vercel.Path.V1.Observability.Metrics.Schema { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Metrics.Schema {
    public func get(
        teamId: String,
        projectId: [String]? = nil,
        search: String? = nil,
        activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        kind: VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery.Kind? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get {
        try await self.contract.v1.observability.metrics.schema.get(
            VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery(teamId: teamId, projectId: projectId, search: search, activeSince: activeSince, limit: limit, cursor: cursor, kind: kind)
        )
    }
}

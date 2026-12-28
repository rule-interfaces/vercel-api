public import Coder
public import IETF_RFC_3339
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Observability.Metrics {
    public struct Attributes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Metrics {
    public var attributes: Vercel.Path.V1.Observability.Metrics.Attributes { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Metrics.Attributes {
    public func list(
        teamId: String,
        metric: String,
        projectId: [String]? = nil,
        search: String? = nil,
        activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Attributes.Reply.List {
        try await self.contract.v1.observability.metrics.attributes.list(
            VercelContracts4.V1.Observability.Metrics.Attributes.Request.ListQuery(
                teamId: teamId,
                metric: metric,
                projectId: projectId,
                search: search,
                activeSince: activeSince,
                limit: limit,
                cursor: cursor
            )
        )
    }
}

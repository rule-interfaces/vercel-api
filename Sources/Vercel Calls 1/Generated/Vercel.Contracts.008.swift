public import Vercel_Contracts_1
import Vercel_Contracts_7

extension Vercel.Path.V1.Observability.Metrics {
    public struct Metadata: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Metrics {
    public var metadata: Vercel.Path.V1.Observability.Metrics.Metadata { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Metrics.Metadata {
    public func get(teamId: String, metric: String) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Metadata.Reply.Get {
        try await self.contract.v1.observability.metrics.metadata.get(VercelContracts1.V1.Observability.Metrics.Metadata.Request.GetQuery(teamId: teamId, metric: metric))
    }

    public func replace(
        teamId: String,
        metric: String,
        unit: VercelContracts1.V1.Observability.Metrics.Metadata.Request.Replace.Unit,
        description: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Metadata.Reply.Replace {
        try await self.contract.v1.observability.metrics.metadata.replace(
            VercelContracts1.V1.Observability.Metrics.Metadata.Request.ReplaceQuery(teamId: teamId, metric: metric),
            VercelContracts1.V1.Observability.Metrics.Metadata.Request.Replace(unit: unit, description: description)
        )
    }

    public func delete(teamId: String, metric: String) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Metadata.Reply.Delete {
        try await self.contract.v1.observability.metrics.metadata.delete(VercelContracts1.V1.Observability.Metrics.Metadata.Request.DeleteQuery(teamId: teamId, metric: metric))
    }
}

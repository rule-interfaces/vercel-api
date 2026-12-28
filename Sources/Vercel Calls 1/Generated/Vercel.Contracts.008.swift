import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Observability.Metrics {
    public struct Metadata: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Observability.Metrics {
    public var metadata: Vercel.Path.V1.Observability.Metrics.Metadata { .init(contract: contract) }
}

extension Vercel.Path.V1.Observability.Metrics.Metadata {
    public func get(teamId: String, metric: String) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get {
        try await self.contract.v1.observability.metrics.metadata.get(VercelContracts4.V1.Observability.Metrics.Metadata.Request.GetQuery(teamId: teamId, metric: metric))
    }

    public func replace(
        _ query: VercelContracts4.V1.Observability.Metrics.Metadata.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace {
        try await self.contract.v1.observability.metrics.metadata.replace(query, request)
    }

    public func delete(teamId: String, metric: String) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Delete {
        try await self.contract.v1.observability.metrics.metadata.delete(VercelContracts4.V1.Observability.Metrics.Metadata.Request.DeleteQuery(teamId: teamId, metric: metric))
    }
}

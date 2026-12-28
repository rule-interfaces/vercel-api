import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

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
        _ query: VercelContracts4.V1.Observability.Metrics.Request.CreateQuery,
        _ request: VercelContracts4.V1.Observability.Metrics.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Reply.Create {
        try await self.contract.v1.observability.metrics.create(query, request)
    }
}

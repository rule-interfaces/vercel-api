public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Observability: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var observability: Vercel.Path.V1.Observability { .init(contract: contract) }
}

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
        _ query: VercelContracts1.V1.Observability.Metrics.Request.CreateQuery,
        _ request: VercelContracts1.V1.Observability.Metrics.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Reply.Create {
        try await self.contract.v1.observability.metrics.create(query, request)
    }
}

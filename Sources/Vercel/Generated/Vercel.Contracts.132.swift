public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Observability {
    public struct SchemaStep: Sendable {
        package let contract: VercelContracts.API
        package let metricId: String
    }
}

extension Vercel.Path.V2.Observability {
    public func schema(_ metricId: String) -> Vercel.Path.V2.Observability.SchemaStep { .init(contract: contract, metricId: metricId) }
}

extension Vercel.Path.V2.Observability.SchemaStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [VercelContracts9.V2.Observability.Schema.Reply.List] {
        try await self.contract.v2.observability.schema.list(metricId: self.metricId, VercelContracts9.V2.Observability.Schema.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

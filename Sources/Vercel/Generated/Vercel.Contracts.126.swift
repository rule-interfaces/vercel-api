public import Vercel_Calls_1
public import Vercel_Contracts_5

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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [VercelContracts5.V2.Observability.Schema.Reply.List] {
        try await self.contract.v2.observability.schema.list(metricId: self.metricId, VercelContracts5.V2.Observability.Schema.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

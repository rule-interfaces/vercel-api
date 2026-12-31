public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V2.Observability {
    public struct Schema: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Observability {
    public var schema: Vercel.Path.V2.Observability.Schema { .init(contract: contract) }
}

extension Vercel.Path.V2.Observability.Schema {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Observability.Schema.Reply.Get {
        try await self.contract.v2.observability.schema.get(VercelContracts5.V2.Observability.Schema.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

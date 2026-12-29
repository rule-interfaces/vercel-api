public import JSON
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V2.Observability {
    public struct Query: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Observability {
    public var query: Vercel.Path.V2.Observability.Query { .init(contract: contract) }
}

extension Vercel.Path.V2.Observability.Query {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ query: VercelContracts5.V2.Observability.Query.Request.CreateQuery, _ request: VercelContracts5.V2.Observability.Query.Request.Create) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v2.observability.query.create(query, request)
    }
}

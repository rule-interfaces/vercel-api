import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domains {
    public struct Search: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var search: Vercel.Path.V1.Registrar.Domains.Search { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Search {
    public func create(
        _ query: VercelContracts5.V1.Registrar.Domains.Search.Request.CreateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Search.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Search.Reply.Create {
        try await self.contract.v1.registrar.domains.search.create(query, request)
    }
}

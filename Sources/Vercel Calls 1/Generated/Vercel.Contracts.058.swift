import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domains {
    public struct Price: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var price: Vercel.Path.V1.Registrar.Domains.Price { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Price {
    public func create(
        _ query: VercelContracts5.V1.Registrar.Domains.Price.Request.CreateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Price.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Price.Reply.Create {
        try await self.contract.v1.registrar.domains.price.create(query, request)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domains {
    public struct Buy: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var buy: Vercel.Path.V1.Registrar.Domains.Buy { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Buy {
    public func create(
        _ query: VercelContracts5.V1.Registrar.Domains.Buy.Request.CreateQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Buy.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create {
        try await self.contract.v1.registrar.domains.buy.create(query, request)
    }
}

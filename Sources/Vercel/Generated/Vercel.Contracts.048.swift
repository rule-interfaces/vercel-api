public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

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
        _ query: VercelContracts2.V1.Registrar.Domains.Buy.Request.CreateQuery,
        _ request: VercelContracts2.V1.Registrar.Domains.Buy.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.buy.create(query, request)
    }
}

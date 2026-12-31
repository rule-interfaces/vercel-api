import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Registrar.Domain {
    public struct Price: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var price: Vercel.Path.V1.Registrar.Domain.Price { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.Price {
    public func get(years: String? = nil, teamId: String? = nil) async throws(Vercel.Failure) -> Vercel.GetTldPriceReply {
        try await self.contract.v1.registrar.domains.price.get(domain: self.domain, VercelContracts2.V1.Registrar.Domains.Price.Request.GetQuery(years: years, teamId: teamId))
    }
}

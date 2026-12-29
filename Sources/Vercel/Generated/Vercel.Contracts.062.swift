import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Registrar.Tld {
    public struct Price: Sendable {
        package let contract: VercelContracts.API
        package let tld: String
    }
}

extension Vercel.Path.V1.Registrar.Tld {
    public var price: Vercel.Path.V1.Registrar.Tld.Price { .init(contract: contract, tld: tld) }
}

extension Vercel.Path.V1.Registrar.Tld.Price {
    public func get(years: String? = nil, teamId: String? = nil) async throws(Vercel.Failure) -> Vercel.GetTldPriceReply {
        try await self.contract.v1.registrar.tlds.price.get(tld: self.tld, VercelContracts2.V1.Registrar.Tlds.Price.Request.GetQuery(years: years, teamId: teamId))
    }
}

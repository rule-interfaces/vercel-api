public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Registrar.Domains {
    public struct Price: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var price: Vercel.Path.V1.Registrar.Domains.Price { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Price {
    public func create(domains: [String], teamId: String? = nil, years: Double? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Price.Reply.Create {
        try await self.contract.v1.registrar.domains.price.create(
            VercelContracts2.V1.Registrar.Domains.Price.Request.CreateQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Price.Request.Create(domains: domains, years: years)
        )
    }
}

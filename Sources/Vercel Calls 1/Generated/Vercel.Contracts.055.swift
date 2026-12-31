public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Registrar.Domains {
    public struct Search: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var search: Vercel.Path.V1.Registrar.Domains.Search { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Search {
    public func create(domains: [String], teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Search.Reply.Create {
        try await self.contract.v1.registrar.domains.search.create(
            VercelContracts2.V1.Registrar.Domains.Search.Request.CreateQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Search.Request.Create(domains: domains)
        )
    }
}

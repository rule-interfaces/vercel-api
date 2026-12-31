public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Registrar.Domains {
    public struct Availability: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Registrar.Domains {
    public var availability: Vercel.Path.V1.Registrar.Domains.Availability { .init(contract: contract) }
}

extension Vercel.Path.V1.Registrar.Domains.Availability {
    public func create(domains: [String], teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Availability.Reply.Create {
        try await self.contract.v1.registrar.domains.availability.create(
            VercelContracts2.V1.Registrar.Domains.Availability.Request.CreateQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Availability.Request.Create(domains: domains)
        )
    }
}

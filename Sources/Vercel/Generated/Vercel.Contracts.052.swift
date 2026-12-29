public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct Availability: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var availability: Vercel.Path.V1.Registrar.Domain.Availability { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.Availability {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Availability.Reply.Get {
        try await self.contract.v1.registrar.domains.availability.get(domain: self.domain, VercelContracts2.V1.Registrar.Domains.Availability.Request.GetQuery(teamId: teamId))
    }
}

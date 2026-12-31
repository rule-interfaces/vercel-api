import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct Nameservers: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var nameservers: Vercel.Path.V1.Registrar.Domain.Nameservers { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.Nameservers {
    public func update(nameservers: [String], teamId: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.registrar.domains.nameservers.update(
            domain: self.domain,
            VercelContracts2.V1.Registrar.Domains.Nameservers.Request.UpdateQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Nameservers.Request.Update(nameservers: nameservers)
        )
    }
}

import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct AutoRenew: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var autoRenew: Vercel.Path.V1.Registrar.Domain.AutoRenew { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.AutoRenew {
    public func update(autoRenew: Bool, teamId: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.registrar.domains.autoRenew.update(
            domain: self.domain,
            VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.UpdateQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.Update(autoRenew: autoRenew)
        )
    }
}

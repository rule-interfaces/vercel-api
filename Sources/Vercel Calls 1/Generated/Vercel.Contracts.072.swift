import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct ContactVerification: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var contactVerification: Vercel.Path.V1.Registrar.Domain.ContactVerification { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.ContactVerification {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.ContactVerification.Reply.Get {
        try await self.contract.v1.registrar.domains.contactVerification.get(domain: self.domain, VercelContracts5.V1.Registrar.Domains.ContactVerification.Request.GetQuery(teamId: teamId))
    }
}

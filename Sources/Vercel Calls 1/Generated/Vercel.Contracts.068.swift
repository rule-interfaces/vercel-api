import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar.Domain {
    public struct AuthCode: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar.Domain {
    public var authCode: Vercel.Path.V1.Registrar.Domain.AuthCode { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain.AuthCode {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.AuthCode.Reply.Get {
        try await self.contract.v1.registrar.domains.authCode.get(domain: self.domain, VercelContracts5.V1.Registrar.Domains.AuthCode.Request.GetQuery(teamId: teamId))
    }
}

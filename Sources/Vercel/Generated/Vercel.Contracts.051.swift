public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Registrar {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1.Registrar {
    public func domain(_ domain: String) -> Vercel.Path.V1.Registrar.Domain { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V1.Registrar.Domain {
    public func buy(
        _ query: VercelContracts2.V1.Registrar.Domains.Request.BuyDomainQuery,
        _ request: VercelContracts2.V1.Registrar.Domains.Request.BuyDomain
    ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.buyDomain(domain: self.domain, query, request)
    }

    public func renew(
        _ query: VercelContracts2.V1.Registrar.Domains.Request.RenewQuery,
        _ request: VercelContracts2.V1.Registrar.Domains.Request.Renew
    ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.renew(domain: self.domain, query, request)
    }
}

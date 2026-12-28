import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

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
        _ query: VercelContracts5.V1.Registrar.Domains.Request.BuyDomainQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Request.BuyDomain
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain {
        try await self.contract.v1.registrar.domains.buyDomain(domain: self.domain, query, request)
    }

    public func renew(
        _ query: VercelContracts5.V1.Registrar.Domains.Request.RenewQuery,
        _ request: VercelContracts5.V1.Registrar.Domains.Request.Renew
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Reply.Renew {
        try await self.contract.v1.registrar.domains.renew(domain: self.domain, query, request)
    }
}

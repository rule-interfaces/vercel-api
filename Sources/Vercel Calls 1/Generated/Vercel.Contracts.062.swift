import Vercel_Contracts_2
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
        autoRenew: Bool,
        years: Double,
        expectedPrice: Double,
        contactInformation: Vercel.ContactInformation,
        teamId: String? = nil,
        languageCode: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.buyDomain(
            domain: self.domain,
            VercelContracts2.V1.Registrar.Domains.Request.BuyDomainQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Request.BuyDomain(
                autoRenew: autoRenew,
                years: years,
                expectedPrice: expectedPrice,
                contactInformation: contactInformation,
                languageCode: languageCode
            )
        )
    }

    public func renew(years: Double, expectedPrice: Double, teamId: String? = nil, contactInformation: Vercel.ContactInformation2? = nil) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply {
        try await self.contract.v1.registrar.domains.renew(
            domain: self.domain,
            VercelContracts2.V1.Registrar.Domains.Request.RenewQuery(teamId: teamId),
            VercelContracts2.V1.Registrar.Domains.Request.Renew(years: years, expectedPrice: expectedPrice, contactInformation: contactInformation)
        )
    }
}

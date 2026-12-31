public import Vercel_Calls_1
import Vercel_Contracts_6
public import Vercel_Types_4

extension Vercel.Path.V7 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V7 {
    public var domains: Vercel.Path.V7.Domains { .init(contract: contract) }
}

extension Vercel.Path.V7.Domains {
    public func create(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        method: String? = nil,
        cdnEnabled: Bool? = nil,
        zone: Bool? = nil,
        token: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ClaimDomainOwnershipReply {
        try await self.contract.v7.domains.create(
            VercelContracts6.V7.Domains.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V7.Domains.Request.Create(name: name, method: method, cdnEnabled: cdnEnabled, zone: zone, token: token)
        )
    }
}

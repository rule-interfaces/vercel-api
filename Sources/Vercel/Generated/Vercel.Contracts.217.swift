public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V6.Domain {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V6.Domain {
    public var config: Vercel.Path.V6.Domain.Config { .init(contract: contract, domain: domain) }
}

extension Vercel.Path.V6.Domain.Config {
    public func get(
        projectIdOrName: String? = nil,
        strict: VercelContracts11.V6.Domains.Config.Request.GetQuery.Strict? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V6.Domains.Config.Reply.Get {
        try await self.contract.v6.domains.config.get(
            domain: self.domain,
            VercelContracts11.V6.Domains.Config.Request.GetQuery(projectIdOrName: projectIdOrName, strict: strict, teamId: teamId, slug: slug)
        )
    }
}

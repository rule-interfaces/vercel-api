public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall.Config {
    public struct GenerateRule: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall.Config {
    public var generateRule: Vercel.Path.V1.Security.Firewall.Config.GenerateRule { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Config.GenerateRule {
    public func create(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.Firewall.Config.GenerateRule.Reply.Create {
        try await self.contract.v1.security.firewall.config.generateRule.create(
            VercelContracts4.V1.Security.Firewall.Config.GenerateRule.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

import Vercel_Contracts_14
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_3
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall.TeamConfig {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall.TeamConfig {
    public var projects: Vercel.Path.V1.Security.Firewall.TeamConfig.Projects { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.TeamConfig.Projects {
    public func list(projectIds: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [String: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List] {
        try await self.contract.v1.security.firewall.teamConfig.projects.list(
            VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Request.ListQuery(projectIds: projectIds, teamId: teamId, slug: slug)
        )
    }
}

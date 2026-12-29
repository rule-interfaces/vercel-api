public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct TeamConfig: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var teamConfig: Vercel.Path.V1.Security.Firewall.TeamConfig { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.TeamConfig {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetSecurityFirewallConfigReply {
        try await self.contract.v1.security.firewall.teamConfig.get(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func replace(
        _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.PutFirewallConfigReply {
        try await self.contract.v1.security.firewall.teamConfig.replace(query, request)
    }

    public func update(
        _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody
    ) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.teamConfig.update(query, request)
    }
}

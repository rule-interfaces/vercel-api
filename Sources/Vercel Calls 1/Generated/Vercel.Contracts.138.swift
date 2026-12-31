public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_3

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
        firewallEnabled: Bool,
        teamId: String? = nil,
        slug: String? = nil,
        managedRules: [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules]? = nil,
        crs: Vercel.Crs2? = nil,
        rules: [VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules]? = nil,
        rulesets: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets? = nil,
        ips: [Vercel.Ips2]? = nil,
        botIdEnabled: Bool? = nil,
        logHeaders: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.LogHeaders? = nil
    ) async throws(Vercel.Failure) -> Vercel.PutFirewallConfigReply {
        try await self.contract.v1.security.firewall.teamConfig.replace(
            VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace(
                firewallEnabled: firewallEnabled,
                managedRules: managedRules,
                crs: crs,
                rules: rules,
                rulesets: rulesets,
                ips: ips,
                botIdEnabled: botIdEnabled,
                logHeaders: logHeaders
            )
        )
    }

    public func update(
        _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody
    ) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.teamConfig.update(query, request)
    }
}

public import JSON
public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel.Path.V1.Security.Firewall {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var config: Vercel.Path.V1.Security.Firewall.Config { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Config {
    public func get() async throws(Vercel.Failure) -> Vercel.GetSecurityFirewallConfigReply { try await self.contract.v1.security.firewall.config.get() }

    public func replace(
        projectId: String,
        firewallEnabled: Bool,
        teamId: String? = nil,
        slug: String? = nil,
        managedRules: JSON? = nil,
        crs: Vercel.Crs2? = nil,
        rules: [VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules]? = nil,
        rulesets: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets? = nil,
        ips: [Vercel.Ips2]? = nil,
        botIdEnabled: Bool? = nil,
        logHeaders: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.LogHeaders? = nil
    ) async throws(Vercel.Failure) -> Vercel.PutFirewallConfigReply {
        try await self.contract.v1.security.firewall.config.replace(
            VercelContracts4.V1.Security.Firewall.Config.Request.ReplaceQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.Firewall.Config.Request.Replace(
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
        _ query: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.security.firewall.config.update(query, request)
    }
}

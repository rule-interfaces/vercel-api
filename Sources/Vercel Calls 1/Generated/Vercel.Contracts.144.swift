import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct ConfigStep: Sendable {
        package let contract: VercelContracts.API
        package let configVersion: String
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public func config(_ configVersion: String) -> Vercel.Path.V1.Security.Firewall.ConfigStep { .init(contract: contract, configVersion: configVersion) }
}

extension Vercel.Path.V1.Security.Firewall.ConfigStep {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.config.get(
            configVersion: self.configVersion,
            VercelContracts4.V1.Security.Firewall.Config.Request.GetConfigVersionQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> String {
        try await self.contract.v1.security.firewall.config.delete(configVersion: self.configVersion, VercelContracts4.V1.Security.Firewall.Config.Request.DeleteQuery(teamId: teamId, slug: slug))
    }

    public func activate(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.config.activate(configVersion: self.configVersion, VercelContracts4.V1.Security.Firewall.Config.Request.ActivateQuery(teamId: teamId, slug: slug))
    }
}

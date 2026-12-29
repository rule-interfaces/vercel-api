public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct TeamConfigStep: Sendable {
        package let contract: VercelContracts.API
        package let configVersion: String
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public func teamConfig(_ configVersion: String) -> Vercel.Path.V1.Security.Firewall.TeamConfigStep { .init(contract: contract, configVersion: configVersion) }
}

extension Vercel.Path.V1.Security.Firewall.TeamConfigStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.teamConfig.get(
            configVersion: self.configVersion,
            VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetConfigVersionQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionQuery,
        _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody
    ) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.teamConfig.update(configVersion: self.configVersion, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> String {
        try await self.contract.v1.security.firewall.teamConfig.delete(
            configVersion: self.configVersion,
            VercelContracts4.V1.Security.Firewall.TeamConfig.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }

    public func activate(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Versions {
        try await self.contract.v1.security.firewall.teamConfig.activate(
            configVersion: self.configVersion,
            VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ActivateQuery(teamId: teamId, slug: slug)
        )
    }
}

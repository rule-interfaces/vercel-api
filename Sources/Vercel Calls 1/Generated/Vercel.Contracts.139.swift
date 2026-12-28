public import Vercel_Contracts_14
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_3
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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts14.V1.Security.Firewall.TeamConfig.Reply.GetQuery {
        try await self.contract.v1.security.firewall.teamConfig.get(VercelContracts3.V1.Security.Firewall.TeamConfig.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func replace(
        _ query: VercelContracts3.V1.Security.Firewall.TeamConfig.Request.ReplaceQuery,
        _ request: VercelContracts3.V1.Security.Firewall.TeamConfig.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts14.V1.Security.Firewall.TeamConfig.Reply.Replace {
        try await self.contract.v1.security.firewall.teamConfig.replace(query, request)
    }

    public func update(
        _ query: VercelContracts3.V1.Security.Firewall.TeamConfig.Request.UpdateQuery,
        _ request: VercelContracts3.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody
    ) async throws(Vercel.Failure) -> VercelContracts14.V1.Security.Firewall.TeamConfig.Reply.UpdateQuery {
        try await self.contract.v1.security.firewall.teamConfig.update(query, request)
    }
}

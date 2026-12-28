public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Team.FeatureFlags {
    public struct Settings: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team.FeatureFlags {
    public var settings: Vercel.Path.V1.Team.FeatureFlags.Settings { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team.FeatureFlags.Settings {
    public func get(limit: Int64? = nil, cursor: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.FeatureFlags.Settings.Reply.Get {
        try await self.contract.v1.teams.featureFlags.settings.get(teamId: self.teamId, VercelContracts6.V1.Teams.FeatureFlags.Settings.Request.GetQuery(limit: limit, cursor: cursor, slug: slug))
    }
}

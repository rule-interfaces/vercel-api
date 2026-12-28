public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Team.FeatureFlags {
    public struct Flags: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team.FeatureFlags {
    public var flags: Vercel.Path.V1.Team.FeatureFlags.Flags { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team.FeatureFlags.Flags {
    public func list(
        state: VercelContracts6.V1.Teams.FeatureFlags.Flags.Request.ListQuery.State? = nil,
        withMetadata: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        kind: VercelContracts6.V1.Teams.FeatureFlags.Flags.Request.ListQuery.Kind? = nil,
        tags: [String]? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.FeatureFlags.Flags.Reply.List {
        try await self.contract.v1.teams.featureFlags.flags.list(
            teamId: self.teamId,
            VercelContracts6.V1.Teams.FeatureFlags.Flags.Request.ListQuery(state: state, withMetadata: withMetadata, limit: limit, cursor: cursor, search: search, kind: kind, tags: tags, slug: slug)
        )
    }
}

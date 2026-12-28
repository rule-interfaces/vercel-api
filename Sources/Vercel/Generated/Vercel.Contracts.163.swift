public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Team.FeatureFlags {
    public struct Flags: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V2.Team.FeatureFlags {
    public var flags: Vercel.Path.V2.Team.FeatureFlags.Flags { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V2.Team.FeatureFlags.Flags {
    public func list(
        state: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.State? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        kind: VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery.Kind? = nil,
        tags: [String]? = nil,
        createdBy: String? = nil,
        maintainerIds: [String]? = nil,
        includeMarketplaceFlags: Bool? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Teams.FeatureFlags.Flags.Reply.List {
        try await self.contract.v2.teams.featureFlags.flags.list(
            teamId: self.teamId,
            VercelContracts9.V2.Teams.FeatureFlags.Flags.Request.ListQuery(
                state: state,
                limit: limit,
                cursor: cursor,
                search: search,
                kind: kind,
                tags: tags,
                createdBy: createdBy,
                maintainerIds: maintainerIds,
                includeMarketplaceFlags: includeMarketplaceFlags,
                slug: slug
            )
        )
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Project.FeatureFlags {
    public struct Flags: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2.Project.FeatureFlags {
    public var flags: Vercel.Path.V2.Project.FeatureFlags.Flags { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V2.Project.FeatureFlags.Flags {
    public func list(
        state: VercelContracts9.V2.Projects.FeatureFlags.Flags.Request.ListQuery.State? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        tags: [String]? = nil,
        createdBy: String? = nil,
        maintainerIds: [String]? = nil,
        includeMarketplaceFlags: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.FeatureFlags.Flags.Reply.List {
        try await self.contract.v2.projects.featureFlags.flags.list(
            idOrName: self.idOrName,
            VercelContracts9.V2.Projects.FeatureFlags.Flags.Request.ListQuery(
                state: state,
                limit: limit,
                cursor: cursor,
                search: search,
                tags: tags,
                createdBy: createdBy,
                maintainerIds: maintainerIds,
                includeMarketplaceFlags: includeMarketplaceFlags,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

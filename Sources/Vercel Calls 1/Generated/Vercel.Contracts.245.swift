public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Flags: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var flags: Vercel.Path.V1.Project.FeatureFlags.Flags { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Flags {
    public func list(
        state: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery.State? = nil,
        withMetadata: Bool? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        tags: [String]? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.List {
        try await self.contract.v1.projects.featureFlags.flags.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ListQuery(
                state: state,
                withMetadata: withMetadata,
                limit: limit,
                cursor: cursor,
                search: search,
                tags: tags,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func replace(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.ReplaceQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Replace {
        try await self.contract.v1.projects.featureFlags.flags.replace(idOrName: self.idOrName, query, request)
    }
}

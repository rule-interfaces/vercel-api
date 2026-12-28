public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags.Flag {
    public struct Versions: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let flagIdOrSlug: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags.Flag {
    public var versions: Vercel.Path.V1.Project.FeatureFlags.Flag.Versions { .init(contract: contract, idOrName: idOrName, flagIdOrSlug: flagIdOrSlug) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Flag.Versions {
    public func list(
        limit: Double? = nil,
        cursor: String? = nil,
        environment: String? = nil,
        withMetadata: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Reply.List {
        try await self.contract.v1.projects.featureFlags.flags.versions.list(
            idOrName: self.idOrName,
            flagIdOrSlug: self.flagIdOrSlug,
            VercelContracts1.V1.Projects.FeatureFlags.Flags.Versions.Request.ListQuery(limit: limit, cursor: cursor, environment: environment, withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }
}

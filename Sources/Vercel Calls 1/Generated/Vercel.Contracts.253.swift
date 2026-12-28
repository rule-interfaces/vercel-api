public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Flag: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let flagIdOrSlug: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public func flag(_ flagIdOrSlug: String) -> Vercel.Path.V1.Project.FeatureFlags.Flag { .init(contract: contract, idOrName: idOrName, flagIdOrSlug: flagIdOrSlug) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Flag {
    public func get(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Flag {
        try await self.contract.v1.projects.featureFlags.flags.get(
            idOrName: self.idOrName,
            flagIdOrSlug: self.flagIdOrSlug,
            VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.GetQuery(ifMatch: ifMatch, withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Flags.Reply.Update {
        try await self.contract.v1.projects.featureFlags.flags.update(idOrName: self.idOrName, flagIdOrSlug: self.flagIdOrSlug, query, request)
    }

    public func delete(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.featureFlags.flags.delete(
            idOrName: self.idOrName,
            flagIdOrSlug: self.flagIdOrSlug,
            VercelContracts1.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery(ifMatch: ifMatch, withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_3
public import Vercel_Types_4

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
            VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.GetQuery(ifMatch: ifMatch, withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }

    public func update(
        ifMatch: String? = nil,
        withMetadata: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil,
        createdBy: String? = nil,
        message: String? = nil,
        variants: [Vercel.Variants2]? = nil,
        environments: [String: Vercel.Production]? = nil,
        seed: Double? = nil,
        description: String? = nil,
        state: VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update.State? = nil,
        maintainerIds: [String]? = nil,
        permanent: Bool? = nil,
        tags: [String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateFlagReply {
        try await self.contract.v1.projects.featureFlags.flags.update(
            idOrName: self.idOrName,
            flagIdOrSlug: self.flagIdOrSlug,
            VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.UpdateQuery(ifMatch: ifMatch, withMetadata: withMetadata, teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.Update(
                createdBy: createdBy,
                message: message,
                variants: variants,
                environments: environments,
                seed: seed,
                description: description,
                state: state,
                maintainerIds: maintainerIds,
                permanent: permanent,
                tags: tags
            )
        )
    }

    public func delete(ifMatch: String? = nil, withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.featureFlags.flags.delete(
            idOrName: self.idOrName,
            flagIdOrSlug: self.flagIdOrSlug,
            VercelContracts2.V1.Projects.FeatureFlags.Flags.Request.DeleteQuery(ifMatch: ifMatch, withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }
}

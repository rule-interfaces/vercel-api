public import HTTP
public import HTTP_Router_Reply
public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_1

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Settings: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var settings: Vercel.Path.V1.Project.FeatureFlags.Settings { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Settings {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Data2 {
        try await self.contract.v1.projects.featureFlags.settings.get(idOrName: self.idOrName, VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        entities: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]? = nil,
        environments: [String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.Data2 {
        try await self.contract.v1.projects.featureFlags.settings.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update(entities: entities, environments: environments)
        ).body
    }

    public func updateReply(
        teamId: String? = nil,
        slug: String? = nil,
        entities: [VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update.Entities]? = nil,
        environments: [String]? = nil
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.Data2> {
        try await self.contract.v1.projects.featureFlags.settings.update(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.FeatureFlags.Settings.Request.Update(entities: entities, environments: environments)
        )
    }
}

public import HTTP
public import HTTP_Router_Reply
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Get {
        try await self.contract.v1.projects.featureFlags.settings.get(idOrName: self.idOrName, VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update {
        try await self.contract.v1.projects.featureFlags.settings.update(idOrName: self.idOrName, query, request).body
    }

    public func updateReply(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Settings.Request.Update
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, VercelContracts1.V1.Projects.FeatureFlags.Settings.Reply.Update> {
        try await self.contract.v1.projects.featureFlags.settings.update(idOrName: self.idOrName, query, request)
    }
}

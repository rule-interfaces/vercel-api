public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Segments: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public var segments: Vercel.Path.V1.Project.FeatureFlags.Segments { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Segments {
    public func list(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.List {
        try await self.contract.v1.projects.featureFlags.segments.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ListQuery(withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }

    public func replace(
        _ query: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.ReplaceQuery,
        _ request: VercelContracts1.V1.Projects.FeatureFlags.Segments.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.Segments.Reply.Replace {
        try await self.contract.v1.projects.featureFlags.segments.replace(idOrName: self.idOrName, query, request)
    }
}

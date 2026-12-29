public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.Project.FeatureFlags {
    public struct Segment: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let segmentIdOrSlug: String
    }
}

extension Vercel.Path.V1.Project.FeatureFlags {
    public func segment(_ segmentIdOrSlug: String) -> Vercel.Path.V1.Project.FeatureFlags.Segment { .init(contract: contract, idOrName: idOrName, segmentIdOrSlug: segmentIdOrSlug) }
}

extension Vercel.Path.V1.Project.FeatureFlags.Segment {
    public func get(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Segment {
        try await self.contract.v1.projects.featureFlags.segments.get(
            idOrName: self.idOrName,
            segmentIdOrSlug: self.segmentIdOrSlug,
            VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.GetQuery(withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.UpdateQuery,
        _ request: VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.Segment {
        try await self.contract.v1.projects.featureFlags.segments.update(idOrName: self.idOrName, segmentIdOrSlug: self.segmentIdOrSlug, query, request)
    }

    public func delete(withMetadata: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.featureFlags.segments.delete(
            idOrName: self.idOrName,
            segmentIdOrSlug: self.segmentIdOrSlug,
            VercelContracts2.V1.Projects.FeatureFlags.Segments.Request.DeleteQuery(withMetadata: withMetadata, teamId: teamId, slug: slug)
        )
    }
}

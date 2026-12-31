public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.EdgeCache {
    public struct InvalidateByTags: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.EdgeCache {
    public var invalidateByTags: Vercel.Path.V1.EdgeCache.InvalidateByTags { .init(contract: contract) }
}

extension Vercel.Path.V1.EdgeCache.InvalidateByTags {
    public func create(
        projectIdOrName: String,
        tags: VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.Create.Tags,
        teamId: String? = nil,
        slug: String? = nil,
        target: VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.Create.Target? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.invalidateByTags.create(
            VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.CreateQuery(projectIdOrName: projectIdOrName, teamId: teamId, slug: slug),
            VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.Create(tags: tags, target: target)
        )
    }
}

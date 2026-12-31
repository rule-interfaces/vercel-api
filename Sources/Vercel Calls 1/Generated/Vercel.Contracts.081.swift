public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.EdgeCache {
    public struct DangerouslyDeleteByTags: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.EdgeCache {
    public var dangerouslyDeleteByTags: Vercel.Path.V1.EdgeCache.DangerouslyDeleteByTags { .init(contract: contract) }
}

extension Vercel.Path.V1.EdgeCache.DangerouslyDeleteByTags {
    public func create(
        projectIdOrName: String,
        tags: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Tags,
        teamId: String? = nil,
        slug: String? = nil,
        revalidationDeadlineSeconds: Int64? = nil,
        target: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Target? = nil
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.dangerouslyDeleteByTags.create(
            VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.CreateQuery(projectIdOrName: projectIdOrName, teamId: teamId, slug: slug),
            VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create(tags: tags, revalidationDeadlineSeconds: revalidationDeadlineSeconds, target: target)
        )
    }
}

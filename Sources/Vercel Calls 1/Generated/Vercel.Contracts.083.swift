import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.EdgeCache {
    public struct DangerouslyDeleteBySrcImages: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.EdgeCache {
    public var dangerouslyDeleteBySrcImages: Vercel.Path.V1.EdgeCache.DangerouslyDeleteBySrcImages { .init(contract: contract) }
}

extension Vercel.Path.V1.EdgeCache.DangerouslyDeleteBySrcImages {
    public func create(projectIdOrName: String, srcImages: [String], teamId: String? = nil, slug: String? = nil, revalidationDeadlineSeconds: Int64? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.dangerouslyDeleteBySrcImages.create(
            VercelContracts3.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.CreateQuery(projectIdOrName: projectIdOrName, teamId: teamId, slug: slug),
            VercelContracts3.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.Create(srcImages: srcImages, revalidationDeadlineSeconds: revalidationDeadlineSeconds)
        )
    }
}

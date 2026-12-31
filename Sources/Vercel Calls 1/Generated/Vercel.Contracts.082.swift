import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.EdgeCache {
    public struct InvalidateBySrcImages: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.EdgeCache {
    public var invalidateBySrcImages: Vercel.Path.V1.EdgeCache.InvalidateBySrcImages { .init(contract: contract) }
}

extension Vercel.Path.V1.EdgeCache.InvalidateBySrcImages {
    public func create(projectIdOrName: String, srcImages: [String], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.invalidateBySrcImages.create(
            VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Request.CreateQuery(projectIdOrName: projectIdOrName, teamId: teamId, slug: slug),
            VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Request.Create(srcImages: srcImages)
        )
    }
}

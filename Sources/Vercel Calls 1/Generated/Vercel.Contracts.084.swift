import Vercel_Contracts_20
public import Vercel_Contracts_5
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
    public func create(
        _ query: VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.CreateQuery,
        _ request: VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.dangerouslyDeleteBySrcImages.create(query, request)
    }
}

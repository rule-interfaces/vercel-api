public import Vercel_Contracts_3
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
    public func create(
        _ query: VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Request.CreateQuery,
        _ request: VercelContracts3.V1.EdgeCache.InvalidateBySrcImages.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.invalidateBySrcImages.create(query, request)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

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
        _ query: VercelContracts5.V1.EdgeCache.InvalidateByTags.Request.CreateQuery,
        _ request: VercelContracts5.V1.EdgeCache.InvalidateByTags.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.invalidateByTags.create(query, request)
    }
}

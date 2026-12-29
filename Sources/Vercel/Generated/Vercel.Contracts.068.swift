public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct EdgeCache: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var edgeCache: Vercel.Path.V1.EdgeCache { .init(contract: contract) }
}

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
        _ query: VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.CreateQuery,
        _ request: VercelContracts3.V1.EdgeCache.InvalidateByTags.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.invalidateByTags.create(query, request)
    }
}

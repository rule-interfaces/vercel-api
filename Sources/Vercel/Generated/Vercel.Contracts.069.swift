public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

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
        _ query: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.CreateQuery,
        _ request: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.dangerouslyDeleteByTags.create(query, request)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_5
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
        _ query: VercelContracts5.V1.EdgeCache.DangerouslyDeleteByTags.Request.CreateQuery,
        _ request: VercelContracts5.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create
    ) async throws(Vercel.Failure) {
        try await self.contract.v1.edgeCache.dangerouslyDeleteByTags.create(query, request)
    }
}

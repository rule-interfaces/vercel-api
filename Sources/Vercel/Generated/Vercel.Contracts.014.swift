public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Drain: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V1 {
    public func drain(_ id: String) -> Vercel.Path.V1.Drain { .init(contract: contract, id: id) }
}

extension Vercel.Path.V1.Drain {
    public func get(
        includeMetadata: Bool? = nil,
        includeDeliveryStats: Bool? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Get {
        try await self.contract.v1.drains.get(
            id: self.id,
            VercelContracts5.V1.Drains.Request.GetQuery(includeMetadata: includeMetadata, includeDeliveryStats: includeDeliveryStats, includeSecrets: includeSecrets, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts5.V1.Drains.Request.UpdateQuery,
        _ request: VercelContracts5.V1.Drains.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Update {
        try await self.contract.v1.drains.update(id: self.id, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.drains.delete(id: self.id, VercelContracts5.V1.Drains.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

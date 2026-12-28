public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.Storage {
    public struct Store: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.Storage {
    public func store(_ id: String) -> Vercel.Path.Storage.Store { .init(contract: contract, id: id) }
}

extension Vercel.Path.Storage.Store {
    public func get(skipMetadata: Bool? = nil, includeGuides: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts12.Storage.Stores.Reply.Get {
        try await self.contract.storage.stores.get(id: self.id, VercelContracts12.Storage.Stores.Request.GetQuery(skipMetadata: skipMetadata, includeGuides: includeGuides, teamId: teamId, slug: slug))
    }
}

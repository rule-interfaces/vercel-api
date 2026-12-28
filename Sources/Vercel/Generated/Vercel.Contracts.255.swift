public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.Storage.Stores {
    public struct BlobStep: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.Storage.Stores {
    public func blob(_ id: String) -> Vercel.Path.Storage.Stores.BlobStep { .init(contract: contract, id: id) }
}

extension Vercel.Path.Storage.Stores.BlobStep {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts12.Storage.Stores.Blob.Reply.Delete {
        try await self.contract.storage.stores.blob.delete(id: self.id, VercelContracts12.Storage.Stores.Blob.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

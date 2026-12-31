public import Vercel_Calls_1
import Vercel_Contracts_6
public import Vercel_Types_2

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
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Project3 {
        try await self.contract.storage.stores.blob.delete(id: self.id, VercelContracts6.Storage.Stores.Blob.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

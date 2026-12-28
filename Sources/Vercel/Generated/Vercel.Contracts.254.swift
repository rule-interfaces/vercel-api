public import Vercel_Calls_1
public import Vercel_Contracts_12
public import Vercel_Types

extension Vercel.Path.Storage.Stores {
    public struct Blob: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Storage.Stores {
    public var blob: Vercel.Path.Storage.Stores.Blob { .init(contract: contract) }
}

extension Vercel.Path.Storage.Stores.Blob {
    public func create(
        _ query: VercelContracts12.Storage.Stores.Blob.Request.CreateQuery,
        _ request: VercelContracts12.Storage.Stores.Blob.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts12.Storage.Stores.Blob.Reply.Create {
        try await self.contract.storage.stores.blob.create(query, request)
    }
}

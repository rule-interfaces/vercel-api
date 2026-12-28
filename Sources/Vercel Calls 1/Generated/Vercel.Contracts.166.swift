import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Storage.Stores.Integration {
    public struct Direct: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage.Stores.Integration {
    public var direct: Vercel.Path.V1.Storage.Stores.Integration.Direct { .init(contract: contract) }
}

extension Vercel.Path.V1.Storage.Stores.Integration.Direct {
    public func create(
        _ query: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.CreateQuery,
        _ request: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create {
        try await self.contract.v1.storage.stores.integration.direct.create(query, request)
    }
}

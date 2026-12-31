public import Vercel_Types

extension Vercel.Path.V1.Storage.Stores {
    public struct Integration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage.Stores {
    public var integration: Vercel.Path.V1.Storage.Stores.Integration { .init(contract: contract) }
}

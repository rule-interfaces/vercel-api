public import Vercel_Types

extension Vercel.Path.V1.Storage {
    public struct Stores: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage {
    public var stores: Vercel.Path.V1.Storage.Stores { .init(contract: contract) }
}

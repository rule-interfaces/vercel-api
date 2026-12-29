public import Vercel_Types

extension Vercel.Path.Storage {
    public struct Stores: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Storage {
    public var stores: Vercel.Path.Storage.Stores { .init(contract: contract) }
}

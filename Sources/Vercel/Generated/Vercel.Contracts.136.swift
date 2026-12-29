public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Storage: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var storage: Vercel.Path.V1.Storage { .init(contract: contract) }
}

extension Vercel.Path.V1.Storage {
    public struct Stores: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage {
    public var stores: Vercel.Path.V1.Storage.Stores { .init(contract: contract) }
}

extension Vercel.Path.V1.Storage.Stores {
    public struct Integration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Storage.Stores {
    public var integration: Vercel.Path.V1.Storage.Stores.Integration { .init(contract: contract) }
}

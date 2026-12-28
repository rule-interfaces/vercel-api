public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Storage: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var storage: Vercel.Path.V1.Storage { .init(contract: contract) }
}

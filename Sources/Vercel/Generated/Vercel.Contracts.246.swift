public import Vercel_Calls_1

extension Vercel.Path {
    public struct Storage: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var storage: Vercel.Path.Storage { .init(contract: contract) }
}

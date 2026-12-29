public import Vercel_Types

extension Vercel.Path {
    public struct V7: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var v7: Vercel.Path.V7 { .init(contract: contract) }
}

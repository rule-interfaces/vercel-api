public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var events: Vercel.Path.V1.Events { .init(contract: contract) }
}

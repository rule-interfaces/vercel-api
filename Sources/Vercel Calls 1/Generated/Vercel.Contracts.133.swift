public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Security: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var security: Vercel.Path.V1.Security { .init(contract: contract) }
}

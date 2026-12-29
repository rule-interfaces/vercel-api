public import Vercel_Types

extension Vercel.Path.V6 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V6 {
    public var user: Vercel.Path.V6.User { .init(contract: contract) }
}

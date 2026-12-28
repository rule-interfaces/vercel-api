public import Vercel_Calls_1

extension Vercel.Path.V5 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V5 {
    public var user: Vercel.Path.V5.User { .init(contract: contract) }
}

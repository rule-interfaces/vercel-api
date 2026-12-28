public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var user: Vercel.Path.V3.User { .init(contract: contract) }
}

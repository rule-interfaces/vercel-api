public import Vercel_Calls_1

extension Vercel.Path.V5.User {
    public struct Tokens: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V5.User {
    public var tokens: Vercel.Path.V5.User.Tokens { .init(contract: contract) }
}

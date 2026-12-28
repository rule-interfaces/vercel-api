public import Vercel_Types

extension Vercel.Path.V1.Connect {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Connect {
    public var token: Vercel.Path.V1.Connect.Token { .init(contract: contract) }
}

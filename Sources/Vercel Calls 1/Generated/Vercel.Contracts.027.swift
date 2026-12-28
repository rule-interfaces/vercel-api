public import Vercel_Types

extension Vercel.Path.V1.Connect {
    public struct Authorize: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Connect {
    public var authorize: Vercel.Path.V1.Connect.Authorize { .init(contract: contract) }
}

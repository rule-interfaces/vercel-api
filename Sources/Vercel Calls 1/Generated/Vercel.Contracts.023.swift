public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Connect: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var connect: Vercel.Path.V1.Connect { .init(contract: contract) }
}

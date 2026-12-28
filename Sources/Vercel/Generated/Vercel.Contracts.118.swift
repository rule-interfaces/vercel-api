public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Connect: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var connect: Vercel.Path.V2.Connect { .init(contract: contract) }
}

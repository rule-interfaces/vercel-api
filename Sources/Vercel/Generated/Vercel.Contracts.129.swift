public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Observability: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var observability: Vercel.Path.V2.Observability { .init(contract: contract) }
}

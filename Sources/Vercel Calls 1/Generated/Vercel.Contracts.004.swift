public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Observability: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var observability: Vercel.Path.V1.Observability { .init(contract: contract) }
}

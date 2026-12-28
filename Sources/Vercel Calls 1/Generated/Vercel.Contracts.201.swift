public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Query: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var query: Vercel.Path.V1.Query { .init(contract: contract) }
}

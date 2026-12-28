public import Vercel_Types

extension Vercel.Path.V1 {
    public struct EdgeCache: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var edgeCache: Vercel.Path.V1.EdgeCache { .init(contract: contract) }
}

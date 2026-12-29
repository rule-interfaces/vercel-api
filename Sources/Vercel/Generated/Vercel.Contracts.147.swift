public import Vercel_Types

extension Vercel.Path.V1 {
    public struct VercelCi: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var vercelCi: Vercel.Path.V1.VercelCi { .init(contract: contract) }
}

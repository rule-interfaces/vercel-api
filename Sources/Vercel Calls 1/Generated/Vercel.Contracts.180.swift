public import Vercel_Types

extension Vercel.Path.V1.VercelCi {
    public struct Invocations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.VercelCi {
    public var invocations: Vercel.Path.V1.VercelCi.Invocations { .init(contract: contract) }
}

public import Vercel_Types

extension Vercel.Path.V1.VercelCi {
    public struct Invocation: Sendable {
        package let contract: VercelContracts.API
        package let invocationId: String
    }
}

extension Vercel.Path.V1.VercelCi {
    public func invocation(_ invocationId: String) -> Vercel.Path.V1.VercelCi.Invocation { .init(contract: contract, invocationId: invocationId) }
}

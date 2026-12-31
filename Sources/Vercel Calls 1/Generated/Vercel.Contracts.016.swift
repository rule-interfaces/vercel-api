public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Billing: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var billing: Vercel.Path.V1.Billing { .init(contract: contract) }
}

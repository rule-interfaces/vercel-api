public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Kms: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var kms: Vercel.Path.V1.Kms { .init(contract: contract) }
}

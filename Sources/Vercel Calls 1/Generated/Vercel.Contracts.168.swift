public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Vcr: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var vcr: Vercel.Path.V1.Vcr { .init(contract: contract) }
}

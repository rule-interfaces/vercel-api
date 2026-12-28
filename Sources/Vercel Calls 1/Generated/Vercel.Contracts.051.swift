public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var domains: Vercel.Path.V1.Domains { .init(contract: contract) }
}

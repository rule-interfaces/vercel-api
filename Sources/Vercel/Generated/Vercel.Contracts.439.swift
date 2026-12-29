public import Vercel_Types

extension Vercel.Path {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var domains: Vercel.Path.Domains { .init(contract: contract) }
}

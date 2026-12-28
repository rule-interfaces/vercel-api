public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var domains: Vercel.Path.V3.Domains { .init(contract: contract) }
}

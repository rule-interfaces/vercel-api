public import Vercel_Calls_1

extension Vercel.Path.V6 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V6 {
    public var domains: Vercel.Path.V6.Domains { .init(contract: contract) }
}

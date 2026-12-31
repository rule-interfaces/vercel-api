public import Vercel_Calls_1

extension Vercel.Path.V9 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V9 {
    public var domains: Vercel.Path.V9.Domains { .init(contract: contract) }
}

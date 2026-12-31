public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var domains: Vercel.Path.V2.Domains { .init(contract: contract) }
}

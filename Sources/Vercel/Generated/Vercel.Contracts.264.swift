public import Vercel_Calls_1

extension Vercel.Path {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path {
    public func domain(_ domain: String) -> Vercel.Path.Domain { .init(contract: contract, domain: domain) }
}

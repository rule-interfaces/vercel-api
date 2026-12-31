public import Vercel_Calls_1

extension Vercel.Path.V1 {
    public struct Domain: Sendable {
        package let contract: VercelContracts.API
        package let domain: String
    }
}

extension Vercel.Path.V1 {
    public func domain(_ domain: String) -> Vercel.Path.V1.Domain { .init(contract: contract, domain: domain) }
}

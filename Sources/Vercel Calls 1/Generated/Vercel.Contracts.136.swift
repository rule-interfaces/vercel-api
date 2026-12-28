public import Vercel_Types

extension Vercel.Path.V1.Security {
    public struct Firewall: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security {
    public var firewall: Vercel.Path.V1.Security.Firewall { .init(contract: contract) }
}

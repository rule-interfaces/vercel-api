public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Sso: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var sso: Vercel.Path.V1.Integrations.Sso { .init(contract: contract) }
}

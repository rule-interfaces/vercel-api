public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Configuration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var configuration: Vercel.Path.V1.Integrations.Configuration { .init(contract: contract) }
}

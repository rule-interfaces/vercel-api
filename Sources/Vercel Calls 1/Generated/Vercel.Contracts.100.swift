public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var logDrains: Vercel.Path.V1.Integrations.LogDrains { .init(contract: contract) }
}

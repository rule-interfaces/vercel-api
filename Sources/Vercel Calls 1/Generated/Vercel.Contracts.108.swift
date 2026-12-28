public import Vercel_Types

extension Vercel.Path.V1.Integrations.Installation {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Integrations.Installation {
    public var resources: Vercel.Path.V1.Integrations.Installation.Resources { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

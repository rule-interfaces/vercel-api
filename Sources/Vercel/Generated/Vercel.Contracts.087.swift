public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Installation: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func installation(_ integrationConfigurationId: String) -> Vercel.Path.V1.Integrations.Installation { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

extension Vercel.Path.V1.Integrations.Installation {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Integrations.Installation {
    public var resources: Vercel.Path.V1.Integrations.Installation.Resources { .init(contract: contract, integrationConfigurationId: integrationConfigurationId) }
}

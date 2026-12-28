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

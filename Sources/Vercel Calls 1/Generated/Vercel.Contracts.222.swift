public import Vercel_Types

extension Vercel.Path.V1.Deployment.Integration {
    public struct Resources: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Deployment.Integration {
    public var resources: Vercel.Path.V1.Deployment.Integration.Resources { .init(contract: contract, deploymentId: deploymentId, integrationConfigurationId: integrationConfigurationId) }
}

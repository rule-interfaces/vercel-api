public import Vercel_Types

extension Vercel.Path.V1.Deployment {
    public struct Integration: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let integrationConfigurationId: String
    }
}

extension Vercel.Path.V1.Deployment {
    public func integration(_ integrationConfigurationId: String) -> Vercel.Path.V1.Deployment.Integration {
        .init(contract: contract, deploymentId: deploymentId, integrationConfigurationId: integrationConfigurationId)
    }
}

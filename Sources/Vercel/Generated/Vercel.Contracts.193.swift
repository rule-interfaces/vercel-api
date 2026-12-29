public import Vercel_Types

extension Vercel.Path.V1.Deployment.Integration {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Deployment.Integration {
    public func resource(_ resourceId: String) -> Vercel.Path.V1.Deployment.Integration.Resource {
        .init(contract: contract, deploymentId: deploymentId, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId)
    }
}

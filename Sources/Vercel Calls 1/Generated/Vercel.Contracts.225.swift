public import Vercel_Types

extension Vercel.Path.V1.Deployment.Integration.Resource {
    public struct Actions: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let integrationConfigurationId: String
        package let resourceId: String
    }
}

extension Vercel.Path.V1.Deployment.Integration.Resource {
    public var actions: Vercel.Path.V1.Deployment.Integration.Resource.Actions {
        .init(contract: contract, deploymentId: deploymentId, integrationConfigurationId: integrationConfigurationId, resourceId: resourceId)
    }
}

public import Vercel_Types

extension Vercel.Path.V1.Deployment {
    public struct Integrations: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Deployment {
    public var integrations: Vercel.Path.V1.Deployment.Integrations { .init(contract: contract, deploymentId: deploymentId) }
}

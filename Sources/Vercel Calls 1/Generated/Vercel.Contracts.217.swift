public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1 {
    public func deployment(_ deploymentId: String) -> Vercel.Path.V1.Deployment { .init(contract: contract, deploymentId: deploymentId) }
}

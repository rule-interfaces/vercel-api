public import Vercel_Calls_1

extension Vercel.Path.V1.Project {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Project {
    public func deployment(_ deploymentId: String) -> Vercel.Path.V1.Project.Deployment { .init(contract: contract, idOrName: idOrName, deploymentId: deploymentId) }
}

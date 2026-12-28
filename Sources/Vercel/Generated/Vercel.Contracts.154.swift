public import Vercel_Calls_1

extension Vercel.Path.V2 {
    public struct Deployment: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V2 {
    public func deployment(_ deploymentId: String) -> Vercel.Path.V2.Deployment { .init(contract: contract, deploymentId: deploymentId) }
}

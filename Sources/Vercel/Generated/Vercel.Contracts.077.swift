public import Vercel_Calls_1

extension Vercel.Path.V1 {
    public struct Microfrontend: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1 {
    public func microfrontend(_ deploymentId: String) -> Vercel.Path.V1.Microfrontend { .init(contract: contract, deploymentId: deploymentId) }
}

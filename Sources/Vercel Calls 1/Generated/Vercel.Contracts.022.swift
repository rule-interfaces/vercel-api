public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var deployments: Vercel.Path.V1.Deployments { .init(contract: contract) }
}

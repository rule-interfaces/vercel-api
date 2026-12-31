public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var deployments: Vercel.Path.V1.Project.Deployments { .init(contract: contract, idOrName: idOrName) }
}

public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Rollback: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var rollback: Vercel.Path.V1.Project.Rollback { .init(contract: contract, idOrName: idOrName) }
}

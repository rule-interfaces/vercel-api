public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Promote: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var promote: Vercel.Path.V1.Project.Promote { .init(contract: contract, idOrName: idOrName) }
}

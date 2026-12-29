public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Domains: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var domains: Vercel.Path.V1.Project.Domains { .init(contract: contract, idOrName: idOrName) }
}

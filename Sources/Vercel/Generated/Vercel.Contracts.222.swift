public import Vercel_Calls_1

extension Vercel.Path.V9.Project {
    public struct Env: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V9.Project {
    public var env: Vercel.Path.V9.Project.Env { .init(contract: contract, idOrName: idOrName) }
}

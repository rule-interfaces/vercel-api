public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Daemon: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let daemonName: String
    }
}

extension Vercel.Path.V1.Project {
    public func daemon(_ daemonName: String) -> Vercel.Path.V1.Project.Daemon { .init(contract: contract, idOrName: idOrName, daemonName: daemonName) }
}

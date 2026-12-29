public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Project.Daemon {
    public struct Instances: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let daemonName: String
    }
}

extension Vercel.Path.V1.Project.Daemon {
    public var instances: Vercel.Path.V1.Project.Daemon.Instances { .init(contract: contract, idOrName: idOrName, daemonName: daemonName) }
}

extension Vercel.Path.V1.Project.Daemon.Instances {
    public func replace(
        _ query: VercelContracts2.V1.Projects.Daemons.Instances.Request.ReplaceQuery,
        _ request: [String: Int64]
    ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply {
        try await self.contract.v1.projects.daemons.instances.replace(idOrName: self.idOrName, daemonName: self.daemonName, query, request)
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts1.V1.Projects.Daemons.Instances.Request.ReplaceQuery,
        _ request: [String: Int64]
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Daemons.Instances.Reply.Replace {
        try await self.contract.v1.projects.daemons.instances.replace(idOrName: self.idOrName, daemonName: self.daemonName, query, request)
    }
}

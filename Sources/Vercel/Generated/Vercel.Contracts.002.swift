public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.Daemon {
    public struct Instance: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let daemonName: String
        package let instanceId: String
    }
}

extension Vercel.Path.V1.Project.Daemon {
    public func instance(_ instanceId: String) -> Vercel.Path.V1.Project.Daemon.Instance { .init(contract: contract, idOrName: idOrName, daemonName: daemonName, instanceId: instanceId) }
}

extension Vercel.Path.V1.Project.Daemon.Instance {
    public func restart(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Daemons.Instances.Reply.Restart {
        try await self.contract.v1.projects.daemons.instances.restart(
            idOrName: self.idOrName,
            daemonName: self.daemonName,
            instanceId: self.instanceId,
            VercelContracts1.V1.Projects.Daemons.Instances.Request.RestartQuery(customEnvironmentId: customEnvironmentId, teamId: teamId, slug: slug)
        )
    }
}

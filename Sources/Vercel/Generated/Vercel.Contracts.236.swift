import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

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
    public func restart(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply {
        try await self.contract.v1.projects.daemons.instances.restart(
            idOrName: self.idOrName,
            daemonName: self.daemonName,
            instanceId: self.instanceId,
            VercelContracts2.V1.Projects.Daemons.Instances.Request.RestartQuery(customEnvironmentId: customEnvironmentId, teamId: teamId, slug: slug)
        )
    }
}

import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.Project.RollingRelease {
    public struct Start: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public var start: Vercel.Path.V1.Project.RollingRelease.Start { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease.Start {
    public func create(canaryDeploymentId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetRollingReleaseReply {
        try await self.contract.v1.projects.rollingRelease.start.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.RollingRelease.Start.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.RollingRelease.Start.Request.Create(canaryDeploymentId: canaryDeploymentId)
        )
    }
}

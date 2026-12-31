import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.Project.RollingRelease {
    public struct ApproveStage: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public var approveStage: Vercel.Path.V1.Project.RollingRelease.ApproveStage { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease.ApproveStage {
    public func create(nextStageIndex: Double, canaryDeploymentId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetRollingReleaseReply {
        try await self.contract.v1.projects.rollingRelease.approveStage.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.RollingRelease.ApproveStage.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.RollingRelease.ApproveStage.Request.Create(nextStageIndex: nextStageIndex, canaryDeploymentId: canaryDeploymentId)
        )
    }
}

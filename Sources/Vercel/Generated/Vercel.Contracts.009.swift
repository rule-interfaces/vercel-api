public import Vercel_Calls_1
import Vercel_Contracts_19
import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct RollbackStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Project {
    public func rollback(_ deploymentId: String) -> Vercel.Path.V1.Project.RollbackStep { .init(contract: contract, idOrName: idOrName, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Project.RollbackStep {
    public func update(description: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.rollback.update(
            idOrName: self.idOrName,
            deploymentId: self.deploymentId,
            VercelContracts2.V1.Projects.Rollback.Request.UpdateQuery(description: description, teamId: teamId, slug: slug)
        )
    }
}

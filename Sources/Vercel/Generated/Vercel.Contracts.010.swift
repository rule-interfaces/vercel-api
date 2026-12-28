public import Vercel_Calls_1
import Vercel_Contracts_19
import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.RollbackStep {
    public struct UpdateDescription: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Project.RollbackStep {
    public var updateDescription: Vercel.Path.V1.Project.RollbackStep.UpdateDescription { .init(contract: contract, idOrName: idOrName, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Project.RollbackStep.UpdateDescription {
    public func update(description: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.projects.rollback.updateDescription.update(
            idOrName: self.idOrName,
            deploymentId: self.deploymentId,
            VercelContracts2.V1.Projects.Rollback.UpdateDescription.Request.Update(description: description)
        )
    }
}

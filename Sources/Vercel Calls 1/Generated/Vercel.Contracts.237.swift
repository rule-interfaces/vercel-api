public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
    public func create(
        _ query: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create {
        try await self.contract.v1.projects.rollingRelease.approveStage.create(idOrName: self.idOrName, query, request)
    }
}

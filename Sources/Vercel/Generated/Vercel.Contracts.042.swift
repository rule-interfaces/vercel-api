public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.EnvStep {
    public struct UnlinkStep: Sendable {
        package let contract: VercelContracts.API
        package let id: String
        package let projectId: String
    }
}

extension Vercel.Path.V1.EnvStep {
    public func unlink(_ projectId: String) -> Vercel.Path.V1.EnvStep.UnlinkStep { .init(contract: contract, id: id, projectId: projectId) }
}

extension Vercel.Path.V1.EnvStep.UnlinkStep {
    public func update(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Unlink.Reply.Update {
        try await self.contract.v1.env.unlink.update(id: self.id, projectId: self.projectId, VercelContracts6.V1.Env.Unlink.Request.UpdateQuery(teamId: teamId, slug: slug))
    }
}

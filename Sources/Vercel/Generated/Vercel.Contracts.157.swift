public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Deployment {
    public struct CheckRun: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let checkRunId: String
    }
}

extension Vercel.Path.V2.Deployment {
    public func checkRun(_ checkRunId: String) -> Vercel.Path.V2.Deployment.CheckRun { .init(contract: contract, deploymentId: deploymentId, checkRunId: checkRunId) }
}

extension Vercel.Path.V2.Deployment.CheckRun {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Get {
        try await self.contract.v2.deployments.checkRuns.get(
            deploymentId: self.deploymentId,
            checkRunId: self.checkRunId,
            VercelContracts9.V2.Deployments.CheckRuns.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.UpdateQuery,
        _ request: VercelContracts9.V2.Deployments.CheckRuns.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Update {
        try await self.contract.v2.deployments.checkRuns.update(deploymentId: self.deploymentId, checkRunId: self.checkRunId, query, request)
    }
}

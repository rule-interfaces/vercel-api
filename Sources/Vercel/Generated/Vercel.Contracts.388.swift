public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_4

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Runs {
        try await self.contract.v2.deployments.checkRuns.get(
            deploymentId: self.deploymentId,
            checkRunId: self.checkRunId,
            VercelContracts5.V2.Deployments.CheckRuns.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts5.V2.Deployments.CheckRuns.Request.UpdateQuery,
        _ request: VercelContracts5.V2.Deployments.CheckRuns.Request.Update
    ) async throws(Vercel.Failure) -> Vercel.Runs {
        try await self.contract.v2.deployments.checkRuns.update(deploymentId: self.deploymentId, checkRunId: self.checkRunId, query, request)
    }
}

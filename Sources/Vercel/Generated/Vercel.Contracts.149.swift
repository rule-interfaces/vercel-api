public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.V2.Deployment {
    public struct CheckRuns: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V2.Deployment {
    public var checkRuns: Vercel.Path.V2.Deployment.CheckRuns { .init(contract: contract, deploymentId: deploymentId) }
}

extension Vercel.Path.V2.Deployment.CheckRuns {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ListDeploymentCheckRunsReply {
        try await self.contract.v2.deployments.checkRuns.list(deploymentId: self.deploymentId, VercelContracts5.V2.Deployments.CheckRuns.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(checkId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Runs {
        try await self.contract.v2.deployments.checkRuns.create(
            deploymentId: self.deploymentId,
            VercelContracts5.V2.Deployments.CheckRuns.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Deployments.CheckRuns.Request.Create(checkId: checkId)
        )
    }
}

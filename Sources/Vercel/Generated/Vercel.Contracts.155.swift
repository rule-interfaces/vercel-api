public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.List {
        try await self.contract.v2.deployments.checkRuns.list(deploymentId: self.deploymentId, VercelContracts9.V2.Deployments.CheckRuns.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.CreateQuery,
        _ request: VercelContracts9.V2.Deployments.CheckRuns.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Create {
        try await self.contract.v2.deployments.checkRuns.create(deploymentId: self.deploymentId, query, request)
    }
}

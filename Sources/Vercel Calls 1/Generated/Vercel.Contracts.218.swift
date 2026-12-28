import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Deployment {
    public struct Checks: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Deployment {
    public var checks: Vercel.Path.V1.Deployment.Checks { .init(contract: contract, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Deployment.Checks {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Deployments.Checks.Reply.List {
        try await self.contract.v1.deployments.checks.list(deploymentId: self.deploymentId, VercelContracts4.V1.Deployments.Checks.Request.ListQuery(teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: VercelContracts4.V1.Deployments.Checks.Request.CreateQuery,
        _ request: VercelContracts4.V1.Deployments.Checks.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Deployments.Checks.Reply.Create {
        try await self.contract.v1.deployments.checks.create(deploymentId: self.deploymentId, query, request)
    }
}

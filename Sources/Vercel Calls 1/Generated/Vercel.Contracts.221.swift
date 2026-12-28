public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Deployment {
    public struct Check: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let checkId: String
    }
}

extension Vercel.Path.V1.Deployment {
    public func check(_ checkId: String) -> Vercel.Path.V1.Deployment.Check { .init(contract: contract, deploymentId: deploymentId, checkId: checkId) }
}

extension Vercel.Path.V1.Deployment.Check {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Deployments.Checks.Reply.Get {
        try await self.contract.v1.deployments.checks.get(deploymentId: self.deploymentId, checkId: self.checkId, VercelContracts4.V1.Deployments.Checks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        _ query: VercelContracts4.V1.Deployments.Checks.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Deployments.Checks.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Deployments.Checks.Reply.Update {
        try await self.contract.v1.deployments.checks.update(deploymentId: self.deploymentId, checkId: self.checkId, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func rerequest(autoUpdate: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.deployments.checks.rerequest(
            deploymentId: self.deploymentId,
            checkId: self.checkId,
            VercelContracts4.V1.Deployments.Checks.Request.RerequestQuery(autoUpdate: autoUpdate, teamId: teamId, slug: slug)
        )
    }
}

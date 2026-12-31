public import JSON
public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_4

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateCheckReply {
        try await self.contract.v1.deployments.checks.get(deploymentId: self.deploymentId, checkId: self.checkId, VercelContracts1.V1.Deployments.Checks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        path: String? = nil,
        status: VercelContracts1.V1.Deployments.Checks.Request.Update.Status? = nil,
        conclusion: VercelContracts1.V1.Deployments.Checks.Request.Update.Conclusion? = nil,
        detailsUrl: String? = nil,
        output: VercelContracts1.V1.Deployments.Checks.Request.Update.Output? = nil,
        externalId: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateCheckReply {
        try await self.contract.v1.deployments.checks.update(
            deploymentId: self.deploymentId,
            checkId: self.checkId,
            VercelContracts1.V1.Deployments.Checks.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Deployments.Checks.Request.Update(name: name, path: path, status: status, conclusion: conclusion, detailsUrl: detailsUrl, output: output, externalId: externalId)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func rerequest(autoUpdate: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.deployments.checks.rerequest(
            deploymentId: self.deploymentId,
            checkId: self.checkId,
            VercelContracts1.V1.Deployments.Checks.Request.RerequestQuery(autoUpdate: autoUpdate, teamId: teamId, slug: slug)
        )
    }
}

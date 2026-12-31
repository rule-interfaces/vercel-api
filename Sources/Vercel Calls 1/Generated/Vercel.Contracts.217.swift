public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_4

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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Deployments.Checks.Reply.List {
        try await self.contract.v1.deployments.checks.list(deploymentId: self.deploymentId, VercelContracts1.V1.Deployments.Checks.Request.ListQuery(teamId: teamId, slug: slug))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        name: String,
        blocking: Bool,
        teamId: String? = nil,
        slug: String? = nil,
        path: String? = nil,
        detailsUrl: String? = nil,
        externalId: String? = nil,
        rerequestable: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateCheckReply {
        try await self.contract.v1.deployments.checks.create(
            deploymentId: self.deploymentId,
            VercelContracts1.V1.Deployments.Checks.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Deployments.Checks.Request.Create(name: name, blocking: blocking, path: path, detailsUrl: detailsUrl, externalId: externalId, rerequestable: rerequestable)
        )
    }
}

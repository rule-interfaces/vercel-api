public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
import Vercel_Contracts_10
import Vercel_Contracts_17
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V10.Project {
    public struct PromoteStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let deploymentId: String
    }
}

extension Vercel.Path.V10.Project {
    public func promote(_ deploymentId: String) -> Vercel.Path.V10.Project.PromoteStep { .init(contract: contract, idOrName: idOrName, deploymentId: deploymentId) }
}

extension Vercel.Path.V10.Project.PromoteStep {
    public func update(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        _ = try await self.contract.v10.projects.promote.update(
            idOrName: self.idOrName,
            deploymentId: self.deploymentId,
            VercelContracts10.V10.Projects.Promote.Request.UpdateQuery(teamId: teamId, slug: slug)
        )
    }

    public func updateReply(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v10.projects.promote.update(
            idOrName: self.idOrName,
            deploymentId: self.deploymentId,
            VercelContracts10.V10.Projects.Promote.Request.UpdateQuery(teamId: teamId, slug: slug)
        )
    }
}

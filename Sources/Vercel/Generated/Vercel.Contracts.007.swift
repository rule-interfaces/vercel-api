public import HTTP
public import HTTP_Router_Stream
public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.Deployment {
    public struct RuntimeLogs: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Project.Deployment {
    public var runtimeLogs: Vercel.Path.V1.Project.Deployment.RuntimeLogs { .init(contract: contract, idOrName: idOrName, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Project.Deployment.RuntimeLogs {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> HTTP.Stream<VercelContracts1.V1.Projects.Deployments.RuntimeLogs.Reply.Get, Vercel.Failure> {
        try await self.contract.v1.projects.deployments.runtimeLogs.get(
            idOrName: self.idOrName,
            deploymentId: self.deploymentId,
            VercelContracts1.V1.Projects.Deployments.RuntimeLogs.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }
}

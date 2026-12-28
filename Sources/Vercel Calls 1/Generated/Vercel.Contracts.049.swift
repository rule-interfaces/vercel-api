public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Projects {
    public struct Traces: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Projects {
    public var traces: Vercel.Path.V1.Projects.Traces { .init(contract: contract) }
}

extension Vercel.Path.V1.Projects.Traces {
    public func list(projectId: String, requestId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Traces.Reply.List {
        try await self.contract.v1.projects.traces.list(VercelContracts1.V1.Projects.Traces.Request.ListQuery(projectId: projectId, requestId: requestId, teamId: teamId, slug: slug))
    }
}

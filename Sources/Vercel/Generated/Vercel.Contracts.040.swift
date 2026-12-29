public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var projects: Vercel.Path.V1.Projects { .init(contract: contract) }
}

extension Vercel.Path.V1.Projects {
    public struct Traces: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Projects {
    public var traces: Vercel.Path.V1.Projects.Traces { .init(contract: contract) }
}

extension Vercel.Path.V1.Projects.Traces {
    public func list(projectId: String, requestId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Traces.Reply.List {
        try await self.contract.v1.projects.traces.list(VercelContracts2.V1.Projects.Traces.Request.ListQuery(projectId: projectId, requestId: requestId, teamId: teamId, slug: slug))
    }
}

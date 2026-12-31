import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V1.Projects.Traces {
    public struct Session: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Projects.Traces {
    public var session: Vercel.Path.V1.Projects.Traces.Session { .init(contract: contract) }
}

extension Vercel.Path.V1.Projects.Traces.Session {
    public func create(projectId: String, hostname: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetProjectTokenReply {
        try await self.contract.v1.projects.traces.session.create(
            VercelContracts2.V1.Projects.Traces.Session.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Traces.Session.Request.Create(projectId: projectId, hostname: hostname)
        )
    }
}

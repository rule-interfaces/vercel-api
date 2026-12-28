public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Projects.Traces {
    public struct Session: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Projects.Traces {
    public var session: Vercel.Path.V1.Projects.Traces.Session { .init(contract: contract) }
}

extension Vercel.Path.V1.Projects.Traces.Session {
    public func create(
        _ query: VercelContracts1.V1.Projects.Traces.Session.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.Traces.Session.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Traces.Session.Reply.Create {
        try await self.contract.v1.projects.traces.session.create(query, request)
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Sandboxes {
    public struct Sessions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Sandboxes {
    public var sessions: Vercel.Path.V2.Sandboxes.Sessions { .init(contract: contract) }
}

extension Vercel.Path.V2.Sandboxes.Sessions {
    public func list(
        project: String? = nil,
        name: String? = nil,
        limit: Double? = nil,
        cursor: String? = nil,
        sortOrder: VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.List {
        try await self.contract.v2.sandboxes.sessions.list(
            VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery(project: project, name: name, limit: limit, cursor: cursor, sortOrder: sortOrder, teamId: teamId, slug: slug)
        )
    }
}

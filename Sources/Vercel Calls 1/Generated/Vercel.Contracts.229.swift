public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Members: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var members: Vercel.Path.V1.Project.Members { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Members {
    public func list(
        limit: Int64? = nil,
        since: Int64? = nil,
        until: Int64? = nil,
        search: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.List {
        try await self.contract.v1.projects.members.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.Projects.Members.Request.ListQuery(limit: limit, since: since, until: until, search: search, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts1.V1.Projects.Members.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.Members.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.Create {
        try await self.contract.v1.projects.members.create(idOrName: self.idOrName, query, request)
    }
}

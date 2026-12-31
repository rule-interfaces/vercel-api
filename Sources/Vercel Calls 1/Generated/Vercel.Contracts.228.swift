public import Coder
public import Email
public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_2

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
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Members.Reply.List {
        try await self.contract.v1.projects.members.list(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Members.Request.ListQuery(limit: limit, since: since, until: until, search: search, teamId: teamId, slug: slug)
        )
    }

    public func create(
        role: VercelContracts2.V1.Projects.Members.Request.Create.Role,
        teamId: String? = nil,
        slug: String? = nil,
        uid: String? = nil,
        username: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(Vercel.Failure) -> Vercel.Project3 {
        try await self.contract.v1.projects.members.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Members.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Members.Request.Create(role: role, uid: uid, username: username, email: email)
        )
    }
}

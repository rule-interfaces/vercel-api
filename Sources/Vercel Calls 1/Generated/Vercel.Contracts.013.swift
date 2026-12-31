public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct AccessGroups: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var accessGroups: Vercel.Path.V1.AccessGroups { .init(contract: contract) }
}

extension Vercel.Path.V1.AccessGroups {
    public func list(
        projectId: String? = nil,
        search: String? = nil,
        membersLimit: Int64? = nil,
        projectsLimit: Int64? = nil,
        limit: Int64? = nil,
        next: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.AccessGroups.Reply.List {
        try await self.contract.v1.accessGroups.list(
            VercelContracts1.V1.AccessGroups.Request.ListQuery(
                projectId: projectId,
                search: search,
                membersLimit: membersLimit,
                projectsLimit: projectsLimit,
                limit: limit,
                next: next,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        name: String,
        teamId: String? = nil,
        slug: String? = nil,
        projects: [Vercel.Projects]? = nil,
        membersToAdd: [String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.UpdateAccessGroupReply {
        try await self.contract.v1.accessGroups.create(
            VercelContracts1.V1.AccessGroups.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.AccessGroups.Request.Create(name: name, projects: projects, membersToAdd: membersToAdd)
        )
    }
}

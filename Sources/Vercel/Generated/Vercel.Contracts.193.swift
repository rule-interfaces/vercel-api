public import Vercel_Calls_1
public import Vercel_Contracts_11
public import Vercel_Types

extension Vercel.Path.V3.Team {
    public struct Members: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V3.Team {
    public var members: Vercel.Path.V3.Team.Members { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V3.Team.Members {
    public func list(
        limit: Double? = nil,
        since: Double? = nil,
        until: Double? = nil,
        search: String? = nil,
        role: VercelContracts11.V3.Teams.Members.Request.ListQuery.Role? = nil,
        excludeProject: String? = nil,
        eligibleMembersForProjectId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts11.V3.Teams.Members.Reply.List {
        try await self.contract.v3.teams.members.list(
            teamId: self.teamId,
            VercelContracts11.V3.Teams.Members.Request.ListQuery(
                limit: limit,
                since: since,
                until: until,
                search: search,
                role: role,
                excludeProject: excludeProject,
                eligibleMembersForProjectId: eligibleMembersForProjectId,
                slug: slug
            )
        )
    }
}

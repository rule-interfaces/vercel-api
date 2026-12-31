public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel.Path.V2 {
    public struct Team: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V2 {
    public func team(_ teamId: String) -> Vercel.Path.V2.Team { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V2.Team {
    public func invite(_ query: VercelContracts5.V2.Teams.Request.InviteQuery, _ request: [VercelContracts5.V2.Teams.Request.InviteBody]) async throws(Vercel.Failure) -> Vercel.InvitedTeamMember {
        try await self.contract.v2.teams.invite(teamId: self.teamId, query, request)
    }

    public func get(slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Team {
        try await self.contract.v2.teams.get(teamId: self.teamId, VercelContracts5.V2.Teams.Request.GetQuery(slug: slug))
    }

    public func update(_ query: VercelContracts5.V2.Teams.Request.UpdateQuery, _ request: VercelContracts5.V2.Teams.Request.Update) async throws(Vercel.Failure) -> Vercel.Team {
        try await self.contract.v2.teams.update(teamId: self.teamId, query, request)
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_2

extension Vercel.Path.V1.Team {
    public struct Member: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
        package let uid: String
    }
}

extension Vercel.Path.V1.Team {
    public func member(_ uid: String) -> Vercel.Path.V1.Team.Member { .init(contract: contract, teamId: teamId, uid: uid) }
}

extension Vercel.Path.V1.Team.Member {
    public func update(
        confirmed: Bool? = nil,
        role: String? = nil,
        teamPermissions: [VercelContracts3.V1.Teams.Members.Request.Update.TeamPermissions]? = nil,
        projects: [Vercel.Projects]? = nil,
        joinedFrom: VercelContracts3.V1.Teams.Members.Request.Update.JoinedFrom? = nil
    ) async throws(Vercel.Failure) -> Vercel.Project3 {
        try await self.contract.v1.teams.members.update(
            teamId: self.teamId,
            uid: self.uid,
            VercelContracts3.V1.Teams.Members.Request.Update(confirmed: confirmed, role: role, teamPermissions: teamPermissions, projects: projects, joinedFrom: joinedFrom)
        )
    }

    public func delete(newDefaultTeamId: String? = nil) async throws(Vercel.Failure) -> Vercel.Project3 {
        try await self.contract.v1.teams.members.delete(teamId: self.teamId, uid: self.uid, VercelContracts3.V1.Teams.Members.Request.DeleteQuery(newDefaultTeamId: newDefaultTeamId))
    }
}

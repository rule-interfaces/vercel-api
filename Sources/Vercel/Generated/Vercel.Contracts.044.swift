public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Team.Members.Teams {
    public struct Join: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team.Members.Teams {
    public var join: Vercel.Path.V1.Team.Members.Teams.Join { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team.Members.Teams.Join {
    public func create(inviteCode: String? = nil) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Members.Teams.Join.Reply.Create {
        try await self.contract.v1.teams.members.teams.join.create(teamId: self.teamId, VercelContracts3.V1.Teams.Members.Teams.Join.Request.Create(inviteCode: inviteCode))
    }
}

public import Vercel_Calls_1
import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_2

extension Vercel.Path.V1.Team {
    public struct Invite: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
        package let inviteId: String
    }
}

extension Vercel.Path.V1.Team {
    public func invite(_ inviteId: String) -> Vercel.Path.V1.Team.Invite { .init(contract: contract, teamId: teamId, inviteId: inviteId) }
}

extension Vercel.Path.V1.Team.Invite {
    public func delete() async throws(Vercel.Failure) -> Vercel.Project3 { try await self.contract.v1.teams.invites.delete(teamId: self.teamId, inviteId: self.inviteId) }
}

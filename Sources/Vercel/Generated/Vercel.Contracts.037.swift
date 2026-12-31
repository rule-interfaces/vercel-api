public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct Team: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1 {
    public func team(_ teamId: String) -> Vercel.Path.V1.Team { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team {
    public func update(roles: [String: Vercel.Roles], slug: String? = nil) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply {
        try await self.contract.v1.teams.update(teamId: self.teamId, VercelContracts3.V1.Teams.RequestValues.UpdateQuery(slug: slug), VercelContracts3.V1.Teams.RequestValues.Update(roles: roles))
    }

    public func delete(newDefaultTeamId: String? = nil, slug: String? = nil, reasons: [Vercel.Reasons]? = nil) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Reply.Delete {
        try await self.contract.v1.teams.delete(
            teamId: self.teamId,
            VercelContracts3.V1.Teams.RequestValues.DeleteQuery(newDefaultTeamId: newDefaultTeamId, slug: slug),
            VercelContracts3.V1.Teams.RequestValues.Delete(reasons: reasons)
        )
    }
}

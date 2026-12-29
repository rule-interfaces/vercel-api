public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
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
    public func update(
        _ query: VercelContracts3.V1.Teams.RequestValues.UpdateQuery,
        _ request: VercelContracts3.V1.Teams.RequestValues.Update
    ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply {
        try await self.contract.v1.teams.update(teamId: self.teamId, query, request)
    }

    public func delete(
        _ query: VercelContracts3.V1.Teams.RequestValues.DeleteQuery,
        _ request: VercelContracts3.V1.Teams.RequestValues.Delete
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Reply.Delete {
        try await self.contract.v1.teams.delete(teamId: self.teamId, query, request)
    }
}

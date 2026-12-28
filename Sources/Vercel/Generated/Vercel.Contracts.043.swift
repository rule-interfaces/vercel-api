public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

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
        _ query: VercelContracts6.V1.Teams.RequestValues.UpdateQuery,
        _ request: VercelContracts6.V1.Teams.RequestValues.Update
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Update {
        try await self.contract.v1.teams.update(teamId: self.teamId, query, request)
    }

    public func delete(
        _ query: VercelContracts6.V1.Teams.RequestValues.DeleteQuery,
        _ request: VercelContracts6.V1.Teams.RequestValues.Delete
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Delete {
        try await self.contract.v1.teams.delete(teamId: self.teamId, query, request)
    }
}

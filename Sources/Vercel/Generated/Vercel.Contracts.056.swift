public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Team {
    public struct Microfrontend: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
        package let groupId: String
    }
}

extension Vercel.Path.V1.Team {
    public func microfrontend(_ groupId: String) -> Vercel.Path.V1.Team.Microfrontend { .init(contract: contract, teamId: teamId, groupId: groupId) }
}

extension Vercel.Path.V1.Team.Microfrontend {
    public func update(
        _ query: VercelContracts6.V1.Teams.Microfrontends.Request.UpdateQuery,
        _ request: VercelContracts6.V1.Teams.Microfrontends.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Microfrontends.Reply.Update {
        try await self.contract.v1.teams.microfrontends.update(teamId: self.teamId, groupId: self.groupId, query, request)
    }

    public func delete(slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.teams.microfrontends.delete(teamId: self.teamId, groupId: self.groupId, VercelContracts6.V1.Teams.Microfrontends.Request.DeleteQuery(slug: slug))
    }
}

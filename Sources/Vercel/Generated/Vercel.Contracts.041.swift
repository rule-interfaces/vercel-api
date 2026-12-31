public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1.Team {
    public struct Request: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var request: Vercel.Path.V1.Team.Request { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team.Request {
    public func create(joinedFrom: VercelContracts3.V1.Teams.Request.Request.Create.JoinedFrom) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Request.Reply.Create {
        try await self.contract.v1.teams.request.create(teamId: self.teamId, VercelContracts3.V1.Teams.Request.Request.Create(joinedFrom: joinedFrom))
    }
}

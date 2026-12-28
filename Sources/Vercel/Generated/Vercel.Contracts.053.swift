public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Team {
    public struct RequestStep: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
        package let userId: String
    }
}

extension Vercel.Path.V1.Team {
    public func request(_ userId: String) -> Vercel.Path.V1.Team.RequestStep { .init(contract: contract, teamId: teamId, userId: userId) }
}

extension Vercel.Path.V1.Team.RequestStep {
    public func get() async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Request.Reply.Get { try await self.contract.v1.teams.request.get(teamId: self.teamId, userId: self.userId) }
}

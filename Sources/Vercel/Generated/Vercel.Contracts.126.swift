public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var teams: Vercel.Path.V2.Teams { .init(contract: contract) }
}

extension Vercel.Path.V2.Teams {
    public func list(limit: Double? = nil, since: Double? = nil, until: Double? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Teams.Reply.List {
        try await self.contract.v2.teams.list(VercelContracts9.V2.Teams.Request.ListQuery(limit: limit, since: since, until: until))
    }
}

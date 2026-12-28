public import Vercel_Calls_1

extension Vercel.Path.V1.Team.Members {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team.Members {
    public var teams: Vercel.Path.V1.Team.Members.Teams { .init(contract: contract, teamId: teamId) }
}

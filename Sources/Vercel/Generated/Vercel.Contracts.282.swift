public import Vercel_Types

extension Vercel.Path.V1.Team {
    public struct Members: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var members: Vercel.Path.V1.Team.Members { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team.Members {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team.Members {
    public var teams: Vercel.Path.V1.Team.Members.Teams { .init(contract: contract, teamId: teamId) }
}

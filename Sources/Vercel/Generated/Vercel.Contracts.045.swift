public import Vercel_Calls_1

extension Vercel.Path.V1.Team {
    public struct Invites: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var invites: Vercel.Path.V1.Team.Invites { .init(contract: contract, teamId: teamId) }
}

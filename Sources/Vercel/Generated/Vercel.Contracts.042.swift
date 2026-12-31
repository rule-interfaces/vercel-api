public import Vercel_Calls_1

extension Vercel.Path.V1.Team {
    public struct Members: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var members: Vercel.Path.V1.Team.Members { .init(contract: contract, teamId: teamId) }
}

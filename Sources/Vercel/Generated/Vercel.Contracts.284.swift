public import Vercel_Types

extension Vercel.Path.V1.Team {
    public struct Invites: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var invites: Vercel.Path.V1.Team.Invites { .init(contract: contract, teamId: teamId) }
}

extension Vercel.Path.V1.Team {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var microfrontends: Vercel.Path.V1.Team.Microfrontends { .init(contract: contract, teamId: teamId) }
}

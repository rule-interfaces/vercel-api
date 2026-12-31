public import Vercel_Calls_1

extension Vercel.Path.V1.Team {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V1.Team {
    public var microfrontends: Vercel.Path.V1.Team.Microfrontends { .init(contract: contract, teamId: teamId) }
}

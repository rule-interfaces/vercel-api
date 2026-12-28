public import Vercel_Calls_1

extension Vercel.Path.V2.Team {
    public struct FeatureFlags: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V2.Team {
    public var featureFlags: Vercel.Path.V2.Team.FeatureFlags { .init(contract: contract, teamId: teamId) }
}

public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct Team: Sendable {
        package let contract: VercelContracts.API
        package let teamId: String
    }
}

extension Vercel.Path.V3 {
    public func team(_ teamId: String) -> Vercel.Path.V3.Team { .init(contract: contract, teamId: teamId) }
}

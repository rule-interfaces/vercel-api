public import Vercel_Calls_1

extension Vercel.Path.V3 {
    public struct Teams: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V3 {
    public var teams: Vercel.Path.V3.Teams { .init(contract: contract) }
}

public import Vercel_Types

extension Vercel.Path {
    public struct SpeedInsights: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path {
    public var speedInsights: Vercel.Path.SpeedInsights { .init(contract: contract) }
}

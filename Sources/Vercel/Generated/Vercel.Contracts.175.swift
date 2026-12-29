public import Vercel_Types

extension Vercel.Path.V1.Query.WebAnalytics {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query.WebAnalytics {
    public var events: Vercel.Path.V1.Query.WebAnalytics.Events { .init(contract: contract) }
}

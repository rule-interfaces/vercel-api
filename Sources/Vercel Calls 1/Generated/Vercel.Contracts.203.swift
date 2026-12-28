public import Vercel_Types

extension Vercel.Path.V1.Query.WebAnalytics {
    public struct Visits: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query.WebAnalytics {
    public var visits: Vercel.Path.V1.Query.WebAnalytics.Visits { .init(contract: contract) }
}

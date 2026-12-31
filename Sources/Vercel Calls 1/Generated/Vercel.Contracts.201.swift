public import Vercel_Types

extension Vercel.Path.V1.Query {
    public struct WebAnalytics: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query {
    public var webAnalytics: Vercel.Path.V1.Query.WebAnalytics { .init(contract: contract) }
}

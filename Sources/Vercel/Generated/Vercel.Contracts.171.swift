public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Query: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var query: Vercel.Path.V1.Query { .init(contract: contract) }
}

extension Vercel.Path.V1.Query {
    public struct WebAnalytics: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Query {
    public var webAnalytics: Vercel.Path.V1.Query.WebAnalytics { .init(contract: contract) }
}

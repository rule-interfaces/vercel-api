public import Vercel_Calls_1

extension Vercel.Path.Web {
    public struct Insights: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Web {
    public var insights: Vercel.Path.Web.Insights { .init(contract: contract) }
}

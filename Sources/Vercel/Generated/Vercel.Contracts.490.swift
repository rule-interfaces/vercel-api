public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.Web.Insights {
    public struct Toggle: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Web.Insights {
    public var toggle: Vercel.Path.Web.Insights.Toggle { .init(contract: contract) }
}

extension Vercel.Path.Web.Insights.Toggle {
    public func create(
        _ query: VercelContracts6.Web.Insights.Toggle.Request.CreateQuery,
        _ request: VercelContracts6.Web.Insights.Toggle.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts6.Web.Insights.Toggle.Reply.Create {
        try await self.contract.web.insights.toggle.create(query, request)
    }
}

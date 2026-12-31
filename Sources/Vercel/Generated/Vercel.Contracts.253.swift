public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.Web.Insights {
    public struct Toggle: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.Web.Insights {
    public var toggle: Vercel.Path.Web.Insights.Toggle { .init(contract: contract) }
}

extension Vercel.Path.Web.Insights.Toggle {
    public func create(projectId: String, value: Bool) async throws(Vercel.Failure) -> VercelContracts6.Web.Insights.Toggle.Reply.Create {
        try await self.contract.web.insights.toggle.create(
            VercelContracts6.Web.Insights.Toggle.Request.CreateQuery(projectId: projectId),
            VercelContracts6.Web.Insights.Toggle.Request.Create(value: value)
        )
    }
}

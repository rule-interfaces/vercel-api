public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.SpeedInsights {
    public struct Toggle: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.SpeedInsights {
    public var toggle: Vercel.Path.SpeedInsights.Toggle { .init(contract: contract) }
}

extension Vercel.Path.SpeedInsights.Toggle {
    public func create(projectId: String, value: Bool) async throws(Vercel.Failure) -> VercelContracts6.SpeedInsights.Toggle.Reply.Create {
        try await self.contract.speedInsights.toggle.create(
            VercelContracts6.SpeedInsights.Toggle.Request.CreateQuery(projectId: projectId),
            VercelContracts6.SpeedInsights.Toggle.Request.Create(value: value)
        )
    }
}

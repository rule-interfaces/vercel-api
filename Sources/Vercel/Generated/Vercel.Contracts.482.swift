public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.SpeedInsights {
    public struct Toggle: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.SpeedInsights {
    public var toggle: Vercel.Path.SpeedInsights.Toggle { .init(contract: contract) }
}

extension Vercel.Path.SpeedInsights.Toggle {
    public func create(
        _ query: VercelContracts6.SpeedInsights.Toggle.Request.CreateQuery,
        _ request: VercelContracts6.SpeedInsights.Toggle.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts6.SpeedInsights.Toggle.Reply.Create {
        try await self.contract.speedInsights.toggle.create(query, request)
    }
}

public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Billing {
    public struct Buy: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Billing {
    public var buy: Vercel.Path.V1.Billing.Buy { .init(contract: contract) }
}

extension Vercel.Path.V1.Billing.Buy {
    public func create(
        _ query: VercelContracts1.V1.Billing.Buy.Request.CreateQuery,
        _ request: VercelContracts1.V1.Billing.Buy.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Billing.Buy.Reply.Create {
        try await self.contract.v1.billing.buy.create(query, request)
    }
}

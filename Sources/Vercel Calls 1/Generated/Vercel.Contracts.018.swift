public import Vercel_Contracts_1
import Vercel_Contracts_7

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
        item: VercelContracts1.V1.Billing.Buy.Request.Create.Item,
        source: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Billing.Buy.Reply.Create {
        try await self.contract.v1.billing.buy.create(
            VercelContracts1.V1.Billing.Buy.Request.CreateQuery(source: source, teamId: teamId, slug: slug),
            VercelContracts1.V1.Billing.Buy.Request.Create(item: item)
        )
    }
}

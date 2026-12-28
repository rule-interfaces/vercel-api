import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Registrar {
    public struct Order: Sendable {
        package let contract: VercelContracts.API
        package let orderId: String
    }
}

extension Vercel.Path.V1.Registrar {
    public func order(_ orderId: String) -> Vercel.Path.V1.Registrar.Order { .init(contract: contract, orderId: orderId) }
}

extension Vercel.Path.V1.Registrar.Order {
    public func get(teamId: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Orders.Reply.Get {
        try await self.contract.v1.registrar.orders.get(orderId: self.orderId, VercelContracts5.V1.Registrar.Orders.Request.GetQuery(teamId: teamId))
    }
}

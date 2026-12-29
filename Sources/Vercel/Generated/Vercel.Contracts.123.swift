public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity {
    public struct Inventory: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity {
    public var inventory: Vercel.Path.V1.Security.PageIntegrity.Inventory { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Inventory {
    public func delete(
        _ query: VercelContracts4.V1.Security.PageIntegrity.Inventory.Request.DeleteQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Inventory.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Inventory.Reply.Delete {
        try await self.contract.v1.security.pageIntegrity.inventory.delete(query, request)
    }
}

public import Vercel_Contracts_19
import Vercel_Contracts_20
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
        _ query: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.DeleteQuery,
        _ request: VercelContracts19.V1.Security.PageIntegrity.Inventory.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Inventory.Reply.Delete {
        try await self.contract.v1.security.pageIntegrity.inventory.delete(query, request)
    }
}

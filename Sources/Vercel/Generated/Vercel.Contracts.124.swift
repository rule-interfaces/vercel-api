public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Inventory {
    public struct Clear: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Inventory {
    public var clear: Vercel.Path.V1.Security.PageIntegrity.Inventory.Clear { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Inventory.Clear {
    public func create(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Inventory.Clear.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.inventory.clear.create(
            VercelContracts4.V1.Security.PageIntegrity.Inventory.Clear.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

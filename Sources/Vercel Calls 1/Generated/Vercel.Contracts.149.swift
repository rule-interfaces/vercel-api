public import Vercel_Contracts_4
import Vercel_Contracts_7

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
        projectId: String,
        type: VercelContracts4.V1.Security.PageIntegrity.Inventory.Request.Delete.TypeValue,
        teamId: String? = nil,
        slug: String? = nil,
        resourceUrl: String? = nil,
        headerName: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Inventory.Reply.Delete {
        try await self.contract.v1.security.pageIntegrity.inventory.delete(
            VercelContracts4.V1.Security.PageIntegrity.Inventory.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts4.V1.Security.PageIntegrity.Inventory.Request.Delete(type: type, resourceUrl: resourceUrl, headerName: headerName)
        )
    }
}

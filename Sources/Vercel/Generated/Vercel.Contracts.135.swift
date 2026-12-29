public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Delete {
    public struct Batch: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Delete {
    public var batch: Vercel.Path.V1.Security.PageIntegrity.Resources.Delete.Batch { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Delete.Batch {
    public func create(
        _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.resources.delete.batch.create(query, request)
    }
}

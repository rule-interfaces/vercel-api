public import Vercel_Contracts_19
import Vercel_Contracts_20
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
        _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateQuery,
        _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.resources.delete.batch.create(query, request)
    }
}

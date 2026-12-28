public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Approve {
    public struct Batch: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Approve {
    public var batch: Vercel.Path.V1.Security.PageIntegrity.Resources.Approve.Batch { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Approve.Batch {
    public func create(
        _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery,
        _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.resources.approve.batch.create(query, request)
    }
}

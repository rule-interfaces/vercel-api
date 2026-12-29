public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Batch.Request.CreateBody
    ) async throws(Vercel.Failure) -> Vercel.BatchApprovePageIntegrityItemsReply {
        try await self.contract.v1.security.pageIntegrity.resources.approve.batch.create(query, request)
    }
}

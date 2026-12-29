public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public struct Approve: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public var approve: Vercel.Path.V1.Security.PageIntegrity.Resources.Approve { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Approve {
    public func create(
        _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody
    ) async throws(Vercel.Failure) -> Vercel.ApprovePageIntegrityItemReply {
        try await self.contract.v1.security.pageIntegrity.resources.approve.create(query, request)
    }
}

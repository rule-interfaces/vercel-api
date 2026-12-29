public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public struct Reject: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources {
    public var reject: Vercel.Path.V1.Security.PageIntegrity.Resources.Reject { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.PageIntegrity.Resources.Reject {
    public func create(
        _ query: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody
    ) async throws(Vercel.Failure) -> Vercel.ApprovePageIntegrityItemReply {
        try await self.contract.v1.security.pageIntegrity.resources.reject.create(query, request)
    }
}

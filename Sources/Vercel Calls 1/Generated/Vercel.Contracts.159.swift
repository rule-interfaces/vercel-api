public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Request.CreateQuery,
        _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.resources.reject.create(query, request)
    }
}

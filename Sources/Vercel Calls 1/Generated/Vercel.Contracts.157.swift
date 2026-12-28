public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateQuery,
        _ request: VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Reply.Create {
        try await self.contract.v1.security.pageIntegrity.resources.approve.create(query, request)
    }
}

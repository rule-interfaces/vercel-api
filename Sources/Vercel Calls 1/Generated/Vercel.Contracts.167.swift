import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var user: Vercel.Path.V1.User { .init(contract: contract) }
}

extension Vercel.Path.V1.User {
    public func delete(reasons: [VercelContracts8.V1.User.Request.Delete.Reasons]? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.User.Reply.Delete {
        try await self.contract.v1.user.delete(VercelContracts8.V1.User.Request.Delete(reasons: reasons))
    }
}

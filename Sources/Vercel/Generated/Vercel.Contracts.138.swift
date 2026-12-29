public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var user: Vercel.Path.V1.User { .init(contract: contract) }
}

extension Vercel.Path.V1.User {
    public func delete(reasons: [Vercel.Reasons]? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.User.Reply.Delete {
        try await self.contract.v1.user.delete(VercelContracts4.V1.User.Request.Delete(reasons: reasons))
    }
}

extension Vercel.Path.V1 {
    public struct Vcr: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var vcr: Vercel.Path.V1.Vcr { .init(contract: contract) }
}

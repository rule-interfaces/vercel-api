public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct User: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var user: Vercel.Path.V2.User { .init(contract: contract) }
}

extension Vercel.Path.V2.User {
    public func get() async throws(Vercel.Failure) -> VercelContracts9.V2.User.Reply.Get { try await self.contract.v2.user.get() }
}

public import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Security {
    public struct AttackMode: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security {
    public var attackMode: Vercel.Path.V1.Security.AttackMode { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.AttackMode {
    public func create(
        _ query: VercelContracts19.V1.Security.AttackMode.Request.CreateQuery,
        _ request: VercelContracts19.V1.Security.AttackMode.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts19.V1.Security.AttackMode.Reply.Create {
        try await self.contract.v1.security.attackMode.create(query, request)
    }
}

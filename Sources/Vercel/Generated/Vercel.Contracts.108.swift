public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Security: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var security: Vercel.Path.V1.Security { .init(contract: contract) }
}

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
        _ query: VercelContracts4.V1.Security.AttackMode.Request.CreateQuery,
        _ request: VercelContracts4.V1.Security.AttackMode.Request.CreateBody
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Security.AttackMode.Reply.Create {
        try await self.contract.v1.security.attackMode.create(query, request)
    }
}

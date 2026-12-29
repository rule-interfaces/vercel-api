public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Sso: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var sso: Vercel.Path.V1.Integrations.Sso { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Sso {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations.Sso {
    public var token: Vercel.Path.V1.Integrations.Sso.Token { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Sso.Token {
    public func create(_ request: VercelContracts3.V1.Integrations.Sso.Token.Request.CreateBody) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Sso.Token.Reply.Create {
        try await self.contract.v1.integrations.sso.token.create(request)
    }
}

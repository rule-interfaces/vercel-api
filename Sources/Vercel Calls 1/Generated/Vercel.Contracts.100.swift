import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations.Sso {
    public struct Token: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations.Sso {
    public var token: Vercel.Path.V1.Integrations.Sso.Token { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Sso.Token {
    public func create(_ request: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Sso.Token.Reply.Create {
        try await self.contract.v1.integrations.sso.token.create(request)
    }
}

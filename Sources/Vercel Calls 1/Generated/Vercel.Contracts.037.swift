import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Connect {
    public struct TokenStep: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect {
    public func token(_ connector: String) -> Vercel.Path.V1.Connect.TokenStep { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.TokenStep {
    public func update(
        _ query: VercelContracts4.V1.Connect.Token.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Connect.Token.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Connect.Token.Reply.Update {
        try await self.contract.v1.connect.token.update(connector: self.connector, query, request)
    }
}

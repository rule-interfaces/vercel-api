import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Connect {
    public struct AuthorizeStep: Sendable {
        package let contract: VercelContracts.API
        package let connector: String
    }
}

extension Vercel.Path.V1.Connect {
    public func authorize(_ connector: String) -> Vercel.Path.V1.Connect.AuthorizeStep { .init(contract: contract, connector: connector) }
}

extension Vercel.Path.V1.Connect.AuthorizeStep {
    public func update(
        _ query: VercelContracts4.V1.Connect.Authorize.Request.UpdateQuery,
        _ request: VercelContracts4.V1.Connect.Authorize.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Connect.Authorize.Reply.Update {
        try await self.contract.v1.connect.authorize.update(connector: self.connector, query, request)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Kms.Issuer {
    public struct Keys: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public var keys: Vercel.Path.V1.Kms.Issuer.Keys { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer.Keys {
    public func create(
        _ query: VercelContracts7.V1.Kms.Issuers.Keys.Request.CreateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Keys.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Create {
        try await self.contract.v1.kms.issuers.keys.create(issuerId: self.issuerId, query, request)
    }
}

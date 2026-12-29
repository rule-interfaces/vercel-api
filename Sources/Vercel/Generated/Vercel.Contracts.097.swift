public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        _ query: VercelContracts4.V1.Kms.Issuers.Keys.Request.CreateQuery,
        _ request: VercelContracts4.V1.Kms.Issuers.Keys.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.SigningKeys {
        try await self.contract.v1.kms.issuers.keys.create(issuerId: self.issuerId, query, request)
    }
}

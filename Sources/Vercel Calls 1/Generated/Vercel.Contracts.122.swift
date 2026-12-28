import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Kms.Issuer {
    public struct Policies: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public var policies: Vercel.Path.V1.Kms.Issuer.Policies { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer.Policies {
    public func create(
        _ query: VercelContracts7.V1.Kms.Issuers.Policies.Request.CreateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Policies.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Policies.Reply.Create {
        try await self.contract.v1.kms.issuers.policies.create(issuerId: self.issuerId, query, request)
    }
}

import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Kms.Issuer {
    public struct Key: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
        package let keyId: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public func key(_ keyId: String) -> Vercel.Path.V1.Kms.Issuer.Key { .init(contract: contract, issuerId: issuerId, keyId: keyId) }
}

extension Vercel.Path.V1.Kms.Issuer.Key {
    public func activate(
        _ query: VercelContracts7.V1.Kms.Issuers.Keys.Request.ActivateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Keys.Request.Activate
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Activate {
        try await self.contract.v1.kms.issuers.keys.activate(issuerId: self.issuerId, keyId: self.keyId, query, request)
    }

    public func revoke(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Keys.Reply.Revoke {
        try await self.contract.v1.kms.issuers.keys.revoke(issuerId: self.issuerId, keyId: self.keyId, VercelContracts7.V1.Kms.Issuers.Keys.Request.RevokeQuery(teamId: teamId, slug: slug))
    }
}

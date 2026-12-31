import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
    public func activate(teamId: String? = nil, slug: String? = nil, revokePreviousAfterHours: Double? = nil) async throws(Vercel.Failure) -> Vercel.SigningKeys {
        try await self.contract.v1.kms.issuers.keys.activate(
            issuerId: self.issuerId,
            keyId: self.keyId,
            VercelContracts4.V1.Kms.Issuers.Keys.Request.ActivateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Kms.Issuers.Keys.Request.Activate(revokePreviousAfterHours: revokePreviousAfterHours)
        )
    }

    public func revoke(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Issuers {
        try await self.contract.v1.kms.issuers.keys.revoke(issuerId: self.issuerId, keyId: self.keyId, VercelContracts4.V1.Kms.Issuers.Keys.Request.RevokeQuery(teamId: teamId, slug: slug))
    }
}

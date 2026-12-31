public import JSON
import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Kms.Issuer {
    public struct Policy: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
        package let kind: String
        package let policyKey: String
    }
}

extension Vercel.Path.V1.Kms.Issuer {
    public func policy(_ kind: String, _ policyKey: String) -> Vercel.Path.V1.Kms.Issuer.Policy { .init(contract: contract, issuerId: issuerId, kind: kind, policyKey: policyKey) }
}

extension Vercel.Path.V1.Kms.Issuer.Policy {
    public func update(teamId: String? = nil, slug: String? = nil, environments: [String]? = nil, tokenClaims: JSON? = nil) async throws(Vercel.Failure) -> Vercel.Policies {
        try await self.contract.v1.kms.issuers.policies.update(
            issuerId: self.issuerId,
            kind: self.kind,
            policyKey: self.policyKey,
            VercelContracts4.V1.Kms.Issuers.Policies.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Kms.Issuers.Policies.Request.Update(environments: environments, tokenClaims: tokenClaims)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.kms.issuers.policies.delete(
            issuerId: self.issuerId,
            kind: self.kind,
            policyKey: self.policyKey,
            VercelContracts4.V1.Kms.Issuers.Policies.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

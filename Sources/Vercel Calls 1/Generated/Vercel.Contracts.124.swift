import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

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
    public func update(
        _ query: VercelContracts7.V1.Kms.Issuers.Policies.Request.UpdateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Policies.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Policies.Reply.Update {
        try await self.contract.v1.kms.issuers.policies.update(issuerId: self.issuerId, kind: self.kind, policyKey: self.policyKey, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.kms.issuers.policies.delete(
            issuerId: self.issuerId,
            kind: self.kind,
            policyKey: self.policyKey,
            VercelContracts7.V1.Kms.Issuers.Policies.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

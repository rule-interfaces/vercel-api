public import JSON
import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1.Kms {
    public struct Issuer: Sendable {
        package let contract: VercelContracts.API
        package let issuerId: String
    }
}

extension Vercel.Path.V1.Kms {
    public func issuer(_ issuerId: String) -> Vercel.Path.V1.Kms.Issuer { .init(contract: contract, issuerId: issuerId) }
}

extension Vercel.Path.V1.Kms.Issuer {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Issuers {
        try await self.contract.v1.kms.issuers.get(issuerId: self.issuerId, VercelContracts4.V1.Kms.Issuers.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(teamId: String? = nil, slug: String? = nil, name: String? = nil, claimsSchema: JSON? = nil) async throws(Vercel.Failure) -> Vercel.Issuers {
        try await self.contract.v1.kms.issuers.update(
            issuerId: self.issuerId,
            VercelContracts4.V1.Kms.Issuers.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Kms.Issuers.Request.Update(name: name, claimsSchema: claimsSchema)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.kms.issuers.delete(issuerId: self.issuerId, VercelContracts4.V1.Kms.Issuers.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

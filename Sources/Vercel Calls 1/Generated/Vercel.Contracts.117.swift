import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Get {
        try await self.contract.v1.kms.issuers.get(issuerId: self.issuerId, VercelContracts7.V1.Kms.Issuers.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts7.V1.Kms.Issuers.Request.UpdateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Update {
        try await self.contract.v1.kms.issuers.update(issuerId: self.issuerId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.kms.issuers.delete(issuerId: self.issuerId, VercelContracts7.V1.Kms.Issuers.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

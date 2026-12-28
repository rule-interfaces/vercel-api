import Vercel_Contracts_20
public import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Kms {
    public struct Issuers: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Kms {
    public var issuers: Vercel.Path.V1.Kms.Issuers { .init(contract: contract) }
}

extension Vercel.Path.V1.Kms.Issuers {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.List {
        try await self.contract.v1.kms.issuers.list(VercelContracts7.V1.Kms.Issuers.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts7.V1.Kms.Issuers.Request.CreateQuery,
        _ request: VercelContracts7.V1.Kms.Issuers.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Create {
        try await self.contract.v1.kms.issuers.create(query, request)
    }
}

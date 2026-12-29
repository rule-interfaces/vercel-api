public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct Kms: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var kms: Vercel.Path.V1.Kms { .init(contract: contract) }
}

extension Vercel.Path.V1.Kms {
    public struct Issuers: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Kms {
    public var issuers: Vercel.Path.V1.Kms.Issuers { .init(contract: contract) }
}

extension Vercel.Path.V1.Kms.Issuers {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Kms.Issuers.Reply.List {
        try await self.contract.v1.kms.issuers.list(VercelContracts4.V1.Kms.Issuers.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug))
    }

    public func create(_ query: VercelContracts4.V1.Kms.Issuers.Request.CreateQuery, _ request: VercelContracts4.V1.Kms.Issuers.Request.Create) async throws(Vercel.Failure) -> Vercel.Issuers {
        try await self.contract.v1.kms.issuers.create(query, request)
    }
}

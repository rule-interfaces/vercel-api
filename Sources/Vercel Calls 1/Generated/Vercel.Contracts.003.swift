import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1 {
    public struct Perimeters: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var perimeters: Vercel.Path.V1.Perimeters { .init(contract: contract) }
}

extension Vercel.Path.V1.Perimeters {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Perimeters.Reply.List {
        try await self.contract.v1.perimeters.list(VercelContracts4.V1.Perimeters.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug))
    }

    public func create(_ query: VercelContracts4.V1.Perimeters.Request.CreateQuery, _ request: VercelContracts4.V1.Perimeters.Request.Create) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.create(query, request)
    }
}

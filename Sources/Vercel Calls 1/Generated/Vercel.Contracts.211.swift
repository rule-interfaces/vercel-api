import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.Perimeter {
    public struct Versions: Sendable {
        package let contract: VercelContracts.API
        package let perimeterId: String
    }
}

extension Vercel.Path.V1.Perimeter {
    public var versions: Vercel.Path.V1.Perimeter.Versions { .init(contract: contract, perimeterId: perimeterId) }
}

extension Vercel.Path.V1.Perimeter.Versions {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.Perimeters.Versions.Reply.List {
        try await self.contract.v1.perimeters.versions.list(
            perimeterId: self.perimeterId,
            VercelContracts4.V1.Perimeters.Versions.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug)
        )
    }
}

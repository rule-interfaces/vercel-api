public import JSON
public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct Perimeters: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var perimeters: Vercel.Path.V1.Perimeters { .init(contract: contract) }
}

extension Vercel.Path.V1.Perimeters {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Perimeters.Reply.List {
        try await self.contract.v1.perimeters.list(VercelContracts1.V1.Perimeters.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug))
    }

    public func create(
        metadata: VercelContracts1.V1.Perimeters.Request.Create.Metadata,
        defaultRoute: Vercel.DefaultRoute2,
        teamId: String? = nil,
        slug: String? = nil,
        policy: JSON? = nil,
        authorizedWorkloads: [Vercel.AuthorizedWorkloads]? = nil,
        routes: [Vercel.Routes]? = nil
    ) async throws(Vercel.Failure) -> Vercel.Perimeter {
        try await self.contract.v1.perimeters.create(
            VercelContracts1.V1.Perimeters.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.Perimeters.Request.Create(metadata: metadata, defaultRoute: defaultRoute, policy: policy, authorizedWorkloads: authorizedWorkloads, routes: routes)
        )
    }
}

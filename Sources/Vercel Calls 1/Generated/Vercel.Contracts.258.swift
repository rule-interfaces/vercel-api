public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_4

extension Vercel.Path.V1.Project {
    public struct Routes: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var routes: Vercel.Path.V1.Project.Routes { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Routes {
    public func list(
        versionId: String? = nil,
        q: String? = nil,
        filter: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Filter? = nil,
        diff: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Diff? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.List {
        try await self.contract.v1.projects.routes.list(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Routes.Request.ListQuery(versionId: versionId, q: q, filter: filter, diff: diff, teamId: teamId, slug: slug)
        )
    }

    public func create(
        route: Vercel.Route2,
        teamId: String? = nil,
        slug: String? = nil,
        position: VercelContracts2.V1.Projects.Routes.Request.Create.Position? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Create {
        try await self.contract.v1.projects.routes.create(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Routes.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Routes.Request.Create(route: route, position: position)
        )
    }

    public func replace(
        teamId: String? = nil,
        slug: String? = nil,
        overwrite: Bool? = nil,
        routes: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes]? = nil
    ) async throws(Vercel.Failure) -> Vercel.StageRoutesReply {
        try await self.contract.v1.projects.routes.replace(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Routes.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Routes.Request.Replace(overwrite: overwrite, routes: routes)
        )
    }

    public func delete(routeIds: [String], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Delete {
        try await self.contract.v1.projects.routes.delete(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Routes.Request.DeleteQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Routes.Request.Delete(routeIds: routeIds)
        )
    }
}

import Vercel_Contracts_19
public import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts2.V1.Projects.Routes.Request.CreateQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Create {
        try await self.contract.v1.projects.routes.create(idOrName: self.idOrName, query, request)
    }

    public func replace(
        _ query: VercelContracts2.V1.Projects.Routes.Request.ReplaceQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Replace {
        try await self.contract.v1.projects.routes.replace(idOrName: self.idOrName, query, request)
    }

    public func delete(
        _ query: VercelContracts2.V1.Projects.Routes.Request.DeleteQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Delete {
        try await self.contract.v1.projects.routes.delete(idOrName: self.idOrName, query, request)
    }
}

import Vercel_Contracts_19
public import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.Routes {
    public struct Versions: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.Routes {
    public var versions: Vercel.Path.V1.Project.Routes.Versions { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Routes.Versions {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Versions.Reply.List {
        try await self.contract.v1.projects.routes.versions.list(idOrName: self.idOrName, VercelContracts2.V1.Projects.Routes.Versions.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts2.V1.Projects.Routes.Versions.Request.CreateQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Versions.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Versions.Reply.Create {
        try await self.contract.v1.projects.routes.versions.create(idOrName: self.idOrName, query, request)
    }
}

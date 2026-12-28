public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_16
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9.Project {
    public struct CustomEnvironment: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let environmentSlugOrId: String
    }
}

extension Vercel.Path.V9.Project {
    public func customEnvironment(_ environmentSlugOrId: String) -> Vercel.Path.V9.Project.CustomEnvironment {
        .init(contract: contract, idOrName: idOrName, environmentSlugOrId: environmentSlugOrId)
    }
}

extension Vercel.Path.V9.Project.CustomEnvironment {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Get {
        try await self.contract.v9.projects.customEnvironments.get(
            idOrName: self.idOrName,
            environmentSlugOrId: self.environmentSlugOrId,
            VercelContracts10.V9.Projects.CustomEnvironments.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.UpdateQuery,
        _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Update {
        try await self.contract.v9.projects.customEnvironments.update(idOrName: self.idOrName, environmentSlugOrId: self.environmentSlugOrId, query, request)
    }

    public func delete(
        _ query: VercelContracts10.V9.Projects.CustomEnvironments.Request.DeleteQuery,
        _ request: VercelContracts10.V9.Projects.CustomEnvironments.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.CustomEnvironments.Reply.Delete {
        try await self.contract.v9.projects.customEnvironments.delete(idOrName: self.idOrName, environmentSlugOrId: self.environmentSlugOrId, query, request)
    }
}

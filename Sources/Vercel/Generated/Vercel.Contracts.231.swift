public import Vercel_Calls_1
public import Vercel_Contracts_10
import Vercel_Contracts_16
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V9.Project {
    public struct EnvStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let id: String
    }
}

extension Vercel.Path.V9.Project {
    public func env(_ id: String) -> Vercel.Path.V9.Project.EnvStep { .init(contract: contract, idOrName: idOrName, id: id) }
}

extension Vercel.Path.V9.Project.EnvStep {
    public func update(
        _ query: VercelContracts10.V9.Projects.Env.Request.UpdateQuery,
        _ request: VercelContracts10.V9.Projects.Env.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Env.Reply.Update? {
        try await self.contract.v9.projects.env.update(idOrName: self.idOrName, id: self.id, query, request)
    }

    public func delete(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Env.Reply.Delete {
        try await self.contract.v9.projects.env.delete(
            idOrName: self.idOrName,
            id: self.id,
            VercelContracts10.V9.Projects.Env.Request.DeleteQuery(customEnvironmentId: customEnvironmentId, teamId: teamId, slug: slug)
        )
    }
}

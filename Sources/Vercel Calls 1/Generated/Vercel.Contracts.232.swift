public import Vercel_Contracts_2
import Vercel_Contracts_7

extension Vercel.Path.V1.Project {
    public struct Env: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var env: Vercel.Path.V1.Project.Env { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Env {
    public func delete(ids: [String], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Env.Reply.Delete {
        try await self.contract.v1.projects.env.delete(
            idOrName: self.idOrName,
            VercelContracts2.V1.Projects.Env.Request.DeleteQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Projects.Env.Request.Delete(ids: ids)
        )
    }
}

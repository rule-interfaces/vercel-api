public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct EnvStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let id: String
    }
}

extension Vercel.Path.V1.Project {
    public func env(_ id: String) -> Vercel.Path.V1.Project.EnvStep { .init(contract: contract, idOrName: idOrName, id: id) }
}

extension Vercel.Path.V1.Project.EnvStep {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Env.Reply.Get {
        try await self.contract.v1.projects.env.get(idOrName: self.idOrName, id: self.id, VercelContracts1.V1.Projects.Env.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

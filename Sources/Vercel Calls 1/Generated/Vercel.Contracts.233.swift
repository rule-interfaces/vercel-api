public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
    public func delete(
        _ query: VercelContracts1.V1.Projects.Env.Request.DeleteQuery,
        _ request: VercelContracts1.V1.Projects.Env.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Env.Reply.Delete {
        try await self.contract.v1.projects.env.delete(idOrName: self.idOrName, query, request)
    }
}

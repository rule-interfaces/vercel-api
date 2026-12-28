import Vercel_Contracts_19
public import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.Routes {
    public struct Generate: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.Routes {
    public var generate: Vercel.Path.V1.Project.Routes.Generate { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Routes.Generate {
    public func create(
        _ query: VercelContracts2.V1.Projects.Routes.Generate.Request.CreateQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Generate.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Generate.Reply.Create {
        try await self.contract.v1.projects.routes.generate.create(idOrName: self.idOrName, query, request)
    }
}

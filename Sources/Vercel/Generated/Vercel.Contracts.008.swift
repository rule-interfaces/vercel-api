public import Vercel_Calls_1
import Vercel_Contracts_19
public import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Route: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let routeId: String
    }
}

extension Vercel.Path.V1.Project {
    public func route(_ routeId: String) -> Vercel.Path.V1.Project.Route { .init(contract: contract, idOrName: idOrName, routeId: routeId) }
}

extension Vercel.Path.V1.Project.Route {
    public func update(
        _ query: VercelContracts2.V1.Projects.Routes.Request.UpdateQuery,
        _ request: VercelContracts2.V1.Projects.Routes.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Update {
        try await self.contract.v1.projects.routes.update(idOrName: self.idOrName, routeId: self.routeId, query, request)
    }
}

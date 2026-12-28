import Vercel_Contracts_19
public import Vercel_Contracts_2
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Microfrontends: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var microfrontends: Vercel.Path.V1.Project.Microfrontends { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.Microfrontends {
    public func update(
        _ query: VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery,
        _ request: VercelContracts2.V1.Projects.Microfrontends.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
        try await self.contract.v1.projects.microfrontends.update(idOrName: self.idOrName, query, request)
    }
}

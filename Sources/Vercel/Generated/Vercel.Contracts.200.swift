public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Project {
    public struct SharedConnectLinks: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var sharedConnectLinks: Vercel.Path.V1.Project.SharedConnectLinks { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.SharedConnectLinks {
    public func update(
        _ query: VercelContracts2.V1.Projects.SharedConnectLinks.Request.UpdateQuery,
        _ request: VercelContracts2.V1.Projects.SharedConnectLinks.Request.Update
    ) async throws(Vercel.Failure) -> [Vercel.NewConnectConfigurations] {
        try await self.contract.v1.projects.sharedConnectLinks.update(idOrName: self.idOrName, query, request)
    }
}

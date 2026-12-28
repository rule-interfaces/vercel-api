public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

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
        _ query: VercelContracts1.V1.Projects.SharedConnectLinks.Request.UpdateQuery,
        _ request: VercelContracts1.V1.Projects.SharedConnectLinks.Request.Update
    ) async throws(Vercel.Failure) -> [VercelContracts1.V1.Projects.SharedConnectLinks.Reply.Update] {
        try await self.contract.v1.projects.sharedConnectLinks.update(idOrName: self.idOrName, query, request)
    }
}

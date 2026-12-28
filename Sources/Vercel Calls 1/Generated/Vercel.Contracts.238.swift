public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.RollingRelease {
    public struct Start: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public var start: Vercel.Path.V1.Project.RollingRelease.Start { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease.Start {
    public func create(
        _ query: VercelContracts1.V1.Projects.RollingRelease.Start.Request.CreateQuery,
        _ request: VercelContracts1.V1.Projects.RollingRelease.Start.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Start.Reply.Create {
        try await self.contract.v1.projects.rollingRelease.start.create(idOrName: self.idOrName, query, request)
    }
}

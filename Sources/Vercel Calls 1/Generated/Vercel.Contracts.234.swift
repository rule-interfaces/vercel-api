public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct RollingRelease: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project {
    public var rollingRelease: Vercel.Path.V1.Project.RollingRelease { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public func get(
        state: VercelContracts1.V1.Projects.RollingRelease.Request.GetQuery.State? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Reply.Get {
        try await self.contract.v1.projects.rollingRelease.get(idOrName: self.idOrName, VercelContracts1.V1.Projects.RollingRelease.Request.GetQuery(state: state, teamId: teamId, slug: slug))
    }
}

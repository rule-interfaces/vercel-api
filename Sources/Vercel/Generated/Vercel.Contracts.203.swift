public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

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
        state: VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery.State? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetRollingReleaseReply {
        try await self.contract.v1.projects.rollingRelease.get(idOrName: self.idOrName, VercelContracts2.V1.Projects.RollingRelease.Request.GetQuery(state: state, teamId: teamId, slug: slug))
    }
}

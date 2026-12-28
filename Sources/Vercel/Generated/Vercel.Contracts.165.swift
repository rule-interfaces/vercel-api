public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Project {
    public struct RollingRelease: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2.Project {
    public var rollingRelease: Vercel.Path.V2.Project.RollingRelease { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V2.Project.RollingRelease {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.RollingRelease.Reply.Get {
        try await self.contract.v2.projects.rollingRelease.get(idOrName: self.idOrName, VercelContracts9.V2.Projects.RollingRelease.Request.GetQuery(teamId: teamId, slug: slug))
    }
}

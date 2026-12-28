public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project.RollingRelease {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Project.RollingRelease {
    public var config: Vercel.Path.V1.Project.RollingRelease.Config { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Project.RollingRelease.Config {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Get {
        try await self.contract.v1.projects.rollingRelease.config.get(idOrName: self.idOrName, VercelContracts1.V1.Projects.RollingRelease.Config.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Update {
        try await self.contract.v1.projects.rollingRelease.config.update(idOrName: self.idOrName, VercelContracts1.V1.Projects.RollingRelease.Config.Request.UpdateQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.Config.Reply.Delete {
        try await self.contract.v1.projects.rollingRelease.config.delete(idOrName: self.idOrName, VercelContracts1.V1.Projects.RollingRelease.Config.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

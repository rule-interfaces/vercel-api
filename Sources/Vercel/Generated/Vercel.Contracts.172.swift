public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Project.RollingReleaseStep.Stage {
    public struct HealthChecks: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let releaseId: String
        package let stageIndex: Int64
    }
}

extension Vercel.Path.V2.Project.RollingReleaseStep.Stage {
    public var healthChecks: Vercel.Path.V2.Project.RollingReleaseStep.Stage.HealthChecks { .init(contract: contract, idOrName: idOrName, releaseId: releaseId, stageIndex: stageIndex) }
}

extension Vercel.Path.V2.Project.RollingReleaseStep.Stage.HealthChecks {
    public func list(
        limit: Int64? = nil,
        until: Int64? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List {
        try await self.contract.v2.projects.rollingRelease.stages.healthChecks.list(
            idOrName: self.idOrName,
            releaseId: self.releaseId,
            stageIndex: self.stageIndex,
            VercelContracts9.V2.Projects.RollingRelease.Stages.HealthChecks.Request.ListQuery(limit: limit, until: until, teamId: teamId, slug: slug)
        )
    }
}

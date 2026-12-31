public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.V2.Project.Check {
    public struct Runs: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let checkId: String
    }
}

extension Vercel.Path.V2.Project.Check {
    public var runs: Vercel.Path.V2.Project.Check.Runs { .init(contract: contract, idOrName: idOrName, checkId: checkId) }
}

extension Vercel.Path.V2.Project.Check.Runs {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ListDeploymentCheckRunsReply {
        try await self.contract.v2.projects.checks.runs.list(idOrName: self.idOrName, checkId: self.checkId, VercelContracts5.V2.Projects.Checks.Runs.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

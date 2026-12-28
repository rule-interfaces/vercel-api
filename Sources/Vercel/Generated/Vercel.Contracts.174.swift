public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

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
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Runs.Reply.List {
        try await self.contract.v2.projects.checks.runs.list(idOrName: self.idOrName, checkId: self.checkId, VercelContracts9.V2.Projects.Checks.Runs.Request.ListQuery(teamId: teamId, slug: slug))
    }
}

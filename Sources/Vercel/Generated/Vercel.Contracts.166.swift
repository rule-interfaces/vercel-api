public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2.Project {
    public struct Checks: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V2.Project {
    public var checks: Vercel.Path.V2.Project.Checks { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V2.Project.Checks {
    public func list(
        blocks: VercelContracts9.V2.Projects.Checks.Request.ListQuery.Blocks? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.List {
        try await self.contract.v2.projects.checks.list(idOrName: self.idOrName, VercelContracts9.V2.Projects.Checks.Request.ListQuery(blocks: blocks, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts9.V2.Projects.Checks.Request.CreateQuery,
        _ request: VercelContracts9.V2.Projects.Checks.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.Create {
        try await self.contract.v2.projects.checks.create(idOrName: self.idOrName, query, request)
    }
}

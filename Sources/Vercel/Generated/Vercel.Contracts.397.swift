public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_1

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
        blocks: VercelContracts5.V2.Projects.Checks.Request.ListQuery.Blocks? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.Checks.Reply.List {
        try await self.contract.v2.projects.checks.list(idOrName: self.idOrName, VercelContracts5.V2.Projects.Checks.Request.ListQuery(blocks: blocks, teamId: teamId, slug: slug))
    }

    public func create(_ query: VercelContracts5.V2.Projects.Checks.Request.CreateQuery, _ request: VercelContracts5.V2.Projects.Checks.Request.Create) async throws(Vercel.Failure) -> Vercel.Checks2 {
        try await self.contract.v2.projects.checks.create(idOrName: self.idOrName, query, request)
    }
}

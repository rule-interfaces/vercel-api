public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V2.Project {
    public struct Check: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let checkId: String
    }
}

extension Vercel.Path.V2.Project {
    public func check(_ checkId: String) -> Vercel.Path.V2.Project.Check { .init(contract: contract, idOrName: idOrName, checkId: checkId) }
}

extension Vercel.Path.V2.Project.Check {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Checks2 {
        try await self.contract.v2.projects.checks.get(idOrName: self.idOrName, checkId: self.checkId, VercelContracts5.V2.Projects.Checks.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(_ query: VercelContracts5.V2.Projects.Checks.Request.UpdateQuery, _ request: VercelContracts5.V2.Projects.Checks.Request.Update) async throws(Vercel.Failure) -> Vercel.Checks2 {
        try await self.contract.v2.projects.checks.update(idOrName: self.idOrName, checkId: self.checkId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.Checks.Reply.Delete {
        try await self.contract.v2.projects.checks.delete(idOrName: self.idOrName, checkId: self.checkId, VercelContracts5.V2.Projects.Checks.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

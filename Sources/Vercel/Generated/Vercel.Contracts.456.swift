public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V9 {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V9 {
    public func project(_ idOrName: String) -> Vercel.Path.V9.Project { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V9.Project {
    public func get(rollbackInfo: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Reply.Get {
        try await self.contract.v9.projects.get(idOrName: self.idOrName, VercelContracts6.V9.Projects.Request.GetQuery(rollbackInfo: rollbackInfo, teamId: teamId, slug: slug))
    }

    public func update(_ query: VercelContracts6.V9.Projects.Request.UpdateQuery, _ request: VercelContracts6.V9.Projects.Request.Update) async throws(Vercel.Failure) -> Vercel.Projects2 {
        try await self.contract.v9.projects.update(idOrName: self.idOrName, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v9.projects.delete(idOrName: self.idOrName, VercelContracts6.V9.Projects.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

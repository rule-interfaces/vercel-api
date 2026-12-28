import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.AccessGroup {
    public struct Project: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let projectId: String
    }
}

extension Vercel.Path.V1.AccessGroup {
    public func project(_ projectId: String) -> Vercel.Path.V1.AccessGroup.Project { .init(contract: contract, idOrName: idOrName, projectId: projectId) }
}

extension Vercel.Path.V1.AccessGroup.Project {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Get {
        try await self.contract.v1.accessGroups.projects.get(idOrName: self.idOrName, projectId: self.projectId, VercelContracts4.V1.AccessGroups.Projects.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts4.V1.AccessGroups.Projects.Request.UpdateQuery,
        _ request: VercelContracts4.V1.AccessGroups.Projects.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Update {
        try await self.contract.v1.accessGroups.projects.update(idOrName: self.idOrName, projectId: self.projectId, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.accessGroups.projects.delete(
            idOrName: self.idOrName,
            projectId: self.projectId,
            VercelContracts4.V1.AccessGroups.Projects.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

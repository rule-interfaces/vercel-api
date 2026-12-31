public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_1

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateAccessGroupProjectReply {
        try await self.contract.v1.accessGroups.projects.get(idOrName: self.idOrName, projectId: self.projectId, VercelContracts1.V1.AccessGroups.Projects.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        role: VercelContracts1.V1.AccessGroups.Projects.Request.Update.Role,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.CreateAccessGroupProjectReply {
        try await self.contract.v1.accessGroups.projects.update(
            idOrName: self.idOrName,
            projectId: self.projectId,
            VercelContracts1.V1.AccessGroups.Projects.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.AccessGroups.Projects.Request.Update(role: role)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.accessGroups.projects.delete(
            idOrName: self.idOrName,
            projectId: self.projectId,
            VercelContracts1.V1.AccessGroups.Projects.Request.DeleteQuery(teamId: teamId, slug: slug)
        )
    }
}

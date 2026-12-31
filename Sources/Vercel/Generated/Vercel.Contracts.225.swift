public import Vercel_Calls_1
public import Vercel_Contracts_6

extension Vercel.Path.V9.Project {
    public struct EnvStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let id: String
    }
}

extension Vercel.Path.V9.Project {
    public func env(_ id: String) -> Vercel.Path.V9.Project.EnvStep { .init(contract: contract, idOrName: idOrName, id: id) }
}

extension Vercel.Path.V9.Project.EnvStep {
    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        key: String? = nil,
        target: [VercelContracts6.V9.Projects.Env.Request.Update.Target]? = nil,
        gitBranch: String? = nil,
        type: VercelContracts6.V9.Projects.Env.Request.Update.TypeValue? = nil,
        value: String? = nil,
        customEnvironmentIds: [String]? = nil,
        comment: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Env.Reply.Update? {
        try await self.contract.v9.projects.env.update(
            idOrName: self.idOrName,
            id: self.id,
            VercelContracts6.V9.Projects.Env.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts6.V9.Projects.Env.Request.Update(key: key, target: target, gitBranch: gitBranch, type: type, value: value, customEnvironmentIds: customEnvironmentIds, comment: comment)
        )
    }

    public func delete(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Env.Reply.Delete {
        try await self.contract.v9.projects.env.delete(
            idOrName: self.idOrName,
            id: self.id,
            VercelContracts6.V9.Projects.Env.Request.DeleteQuery(customEnvironmentId: customEnvironmentId, teamId: teamId, slug: slug)
        )
    }
}

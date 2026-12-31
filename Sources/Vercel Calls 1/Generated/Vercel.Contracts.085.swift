public import Vercel_Contracts_3
import Vercel_Contracts_7

extension Vercel.Path.V1 {
    public struct Env: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var env: Vercel.Path.V1.Env { .init(contract: contract) }
}

extension Vercel.Path.V1.Env {
    public func list(
        search: String? = nil,
        projectId: String? = nil,
        ids: String? = nil,
        excludeIds: String? = nil,
        excludeIds2: String? = nil,
        excludeProjectId: String? = nil,
        excludeProjectId2: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.List {
        try await self.contract.v1.env.list(
            VercelContracts3.V1.Env.Request.ListQuery(
                search: search,
                projectId: projectId,
                ids: ids,
                excludeIds: excludeIds,
                excludeIds2: excludeIds2,
                excludeProjectId: excludeProjectId,
                excludeProjectId2: excludeProjectId2,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        evs: [VercelContracts3.V1.Env.Request.Create.Evs],
        teamId: String? = nil,
        slug: String? = nil,
        type: VercelContracts3.V1.Env.Request.Create.TypeValue? = nil,
        target: [VercelContracts3.V1.Env.Request.Create.Target]? = nil,
        projectId: [String]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Create {
        try await self.contract.v1.env.create(
            VercelContracts3.V1.Env.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.Env.Request.Create(evs: evs, type: type, target: target, projectId: projectId)
        )
    }

    public func update(
        updates: [String: VercelContracts3.V1.Env.Request.Update.Updates],
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Update {
        try await self.contract.v1.env.update(VercelContracts3.V1.Env.Request.UpdateQuery(teamId: teamId, slug: slug), VercelContracts3.V1.Env.Request.Update(updates: updates))
    }

    public func delete(ids: [String], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Delete {
        try await self.contract.v1.env.delete(VercelContracts3.V1.Env.Request.DeleteQuery(teamId: teamId, slug: slug), VercelContracts3.V1.Env.Request.Delete(ids: ids))
    }
}

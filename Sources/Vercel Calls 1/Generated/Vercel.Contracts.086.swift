import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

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
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.List {
        try await self.contract.v1.env.list(
            VercelContracts6.V1.Env.Request.ListQuery(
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

    public func create(_ query: VercelContracts6.V1.Env.Request.CreateQuery, _ request: VercelContracts6.V1.Env.Request.Create) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Create {
        try await self.contract.v1.env.create(query, request)
    }

    public func update(_ query: VercelContracts6.V1.Env.Request.UpdateQuery, _ request: VercelContracts6.V1.Env.Request.Update) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Update {
        try await self.contract.v1.env.update(query, request)
    }

    public func delete(_ query: VercelContracts6.V1.Env.Request.DeleteQuery, _ request: VercelContracts6.V1.Env.Request.Delete) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Delete {
        try await self.contract.v1.env.delete(query, request)
    }
}

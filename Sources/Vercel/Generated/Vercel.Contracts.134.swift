public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Sandboxes: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2 {
    public var sandboxes: Vercel.Path.V2.Sandboxes { .init(contract: contract) }
}

extension Vercel.Path.V2.Sandboxes {
    public func list(
        project: String? = nil,
        limit: Double? = nil,
        sortBy: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        cursor: String? = nil,
        sortOrder: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortOrder? = nil,
        status: VercelContracts9.V2.Sandboxes.Request.ListQuery.Status? = nil,
        tags: VercelContracts9.V2.Sandboxes.Request.ListQuery.Tags? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.List {
        try await self.contract.v2.sandboxes.list(
            VercelContracts9.V2.Sandboxes.Request.ListQuery(
                project: project,
                limit: limit,
                sortBy: sortBy,
                namePrefix: namePrefix,
                cursor: cursor,
                sortOrder: sortOrder,
                status: status,
                tags: tags,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        _ query: VercelContracts9.V2.Sandboxes.Request.CreateQuery,
        _ request: VercelContracts9.V2.Sandboxes.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Create {
        try await self.contract.v2.sandboxes.create(query, request)
    }
}

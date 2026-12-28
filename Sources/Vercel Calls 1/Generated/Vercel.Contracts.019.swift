import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct BulkRedirects: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var bulkRedirects: Vercel.Path.V1.BulkRedirects { .init(contract: contract) }
}

extension Vercel.Path.V1.BulkRedirects {
    public func list(
        projectId: String,
        versionId: String? = nil,
        q: String? = nil,
        diff: VercelContracts4.V1.BulkRedirects.Request.ListQuery.Diff? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        sortBy: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortBy? = nil,
        sortOrder: VercelContracts4.V1.BulkRedirects.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.List {
        try await self.contract.v1.bulkRedirects.list(
            VercelContracts4.V1.BulkRedirects.Request.ListQuery(
                projectId: projectId,
                versionId: versionId,
                q: q,
                diff: diff,
                page: page,
                perPage: perPage,
                sortBy: sortBy,
                sortOrder: sortOrder,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func replace(
        _ query: VercelContracts4.V1.BulkRedirects.Request.ReplaceQuery,
        _ request: VercelContracts4.V1.BulkRedirects.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Replace {
        try await self.contract.v1.bulkRedirects.replace(query, request)
    }

    public func update(
        _ query: VercelContracts4.V1.BulkRedirects.Request.UpdateQuery,
        _ request: VercelContracts4.V1.BulkRedirects.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Update {
        try await self.contract.v1.bulkRedirects.update(query, request)
    }

    public func delete(
        _ query: VercelContracts4.V1.BulkRedirects.Request.DeleteQuery,
        _ request: VercelContracts4.V1.BulkRedirects.Request.Delete
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Reply.Delete {
        try await self.contract.v1.bulkRedirects.delete(query, request)
    }
}

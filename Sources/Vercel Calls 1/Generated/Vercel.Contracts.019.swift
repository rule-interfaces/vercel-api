public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_4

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
        diff: VercelContracts1.V1.BulkRedirects.Request.ListQuery.Diff? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        sortBy: VercelContracts1.V1.BulkRedirects.Request.ListQuery.SortBy? = nil,
        sortOrder: VercelContracts1.V1.BulkRedirects.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Reply.List {
        try await self.contract.v1.bulkRedirects.list(
            VercelContracts1.V1.BulkRedirects.Request.ListQuery(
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
        _ query: VercelContracts1.V1.BulkRedirects.Request.ReplaceQuery,
        _ request: VercelContracts1.V1.BulkRedirects.Request.Replace
    ) async throws(Vercel.Failure) -> Vercel.StageRedirectsReply {
        try await self.contract.v1.bulkRedirects.replace(query, request)
    }

    public func update(
        projectId: String,
        redirect: VercelContracts1.V1.BulkRedirects.Request.Update.Redirect,
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        restore: Bool? = nil
    ) async throws(Vercel.Failure) -> Vercel.StageRedirectsReply {
        try await self.contract.v1.bulkRedirects.update(
            VercelContracts1.V1.BulkRedirects.Request.UpdateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts1.V1.BulkRedirects.Request.Update(redirect: redirect, name: name, restore: restore)
        )
    }

    public func delete(
        projectId: String,
        redirects: [String],
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Reply.Delete {
        try await self.contract.v1.bulkRedirects.delete(
            VercelContracts1.V1.BulkRedirects.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts1.V1.BulkRedirects.Request.Delete(redirects: redirects, name: name)
        )
    }
}

public import Vercel_Contracts_1
import Vercel_Contracts_7

extension Vercel.Path.V1.BulkRedirects {
    public struct Restore: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.BulkRedirects {
    public var restore: Vercel.Path.V1.BulkRedirects.Restore { .init(contract: contract) }
}

extension Vercel.Path.V1.BulkRedirects.Restore {
    public func create(
        projectId: String,
        redirects: [String],
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Restore.Reply.Create {
        try await self.contract.v1.bulkRedirects.restore.create(
            VercelContracts1.V1.BulkRedirects.Restore.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts1.V1.BulkRedirects.Restore.Request.Create(redirects: redirects, name: name)
        )
    }
}

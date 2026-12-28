import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.BulkRedirects {
    public struct Versions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.BulkRedirects {
    public var versions: Vercel.Path.V1.BulkRedirects.Versions { .init(contract: contract) }
}

extension Vercel.Path.V1.BulkRedirects.Versions {
    public func list(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Versions.Reply.List {
        try await self.contract.v1.bulkRedirects.versions.list(VercelContracts4.V1.BulkRedirects.Versions.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts4.V1.BulkRedirects.Versions.Request.CreateQuery,
        _ request: VercelContracts4.V1.BulkRedirects.Versions.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Versions.Reply.Create {
        try await self.contract.v1.bulkRedirects.versions.create(query, request)
    }
}

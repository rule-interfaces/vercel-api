public import Vercel_Contracts_1
import Vercel_Contracts_7

extension Vercel.Path.V1.BulkRedirects {
    public struct Versions: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.BulkRedirects {
    public var versions: Vercel.Path.V1.BulkRedirects.Versions { .init(contract: contract) }
}

extension Vercel.Path.V1.BulkRedirects.Versions {
    public func list(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Versions.Reply.List {
        try await self.contract.v1.bulkRedirects.versions.list(VercelContracts1.V1.BulkRedirects.Versions.Request.ListQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func create(
        projectId: String,
        id: String,
        action: VercelContracts1.V1.BulkRedirects.Versions.Request.Create.Action,
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Versions.Reply.Create {
        try await self.contract.v1.bulkRedirects.versions.create(
            VercelContracts1.V1.BulkRedirects.Versions.Request.CreateQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts1.V1.BulkRedirects.Versions.Request.Create(id: id, action: action, name: name)
        )
    }
}

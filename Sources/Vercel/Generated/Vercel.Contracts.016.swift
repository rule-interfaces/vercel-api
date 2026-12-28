public import Vercel_Calls_1
import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1.Drive {
    public struct Snapshots: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1.Drive {
    public var snapshots: Vercel.Path.V1.Drive.Snapshots { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive.Snapshots {
    public func list(
        projectId: String? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        sortBy: VercelContracts5.V1.Drives.Snapshots.Request.ListQuery.SortBy? = nil,
        sortOrder: VercelContracts5.V1.Drives.Snapshots.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Snapshots.Reply.List {
        try await self.contract.v1.drives.snapshots.list(
            name: self.name,
            VercelContracts5.V1.Drives.Snapshots.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, sortBy: sortBy, sortOrder: sortOrder, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts5.V1.Drives.Snapshots.Request.CreateQuery,
        _ request: VercelContracts5.V1.Drives.Snapshots.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Snapshots.Reply.Create {
        try await self.contract.v1.drives.snapshots.create(name: self.name, query, request)
    }
}

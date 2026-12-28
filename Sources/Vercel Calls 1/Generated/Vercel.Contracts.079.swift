import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Drives: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var drives: Vercel.Path.V1.Drives { .init(contract: contract) }
}

extension Vercel.Path.V1.Drives {
    public func list(
        projectId: String? = nil,
        limit: Double? = nil,
        cursor: String? = nil,
        sortBy: VercelContracts5.V1.Drives.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        sortOrder: VercelContracts5.V1.Drives.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Reply.List {
        try await self.contract.v1.drives.list(
            VercelContracts5.V1.Drives.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, sortBy: sortBy, namePrefix: namePrefix, sortOrder: sortOrder, teamId: teamId, slug: slug)
        )
    }
}

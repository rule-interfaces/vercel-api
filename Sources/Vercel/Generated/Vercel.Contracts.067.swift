public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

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
        sortBy: VercelContracts3.V1.Drives.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        sortOrder: VercelContracts3.V1.Drives.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ListDrivesV1Reply {
        try await self.contract.v1.drives.list(
            VercelContracts3.V1.Drives.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, sortBy: sortBy, namePrefix: namePrefix, sortOrder: sortOrder, teamId: teamId, slug: slug)
        )
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_3

extension Vercel.Path.V2.Sandboxes {
    public struct Drives: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V2.Sandboxes {
    public var drives: Vercel.Path.V2.Sandboxes.Drives { .init(contract: contract) }
}

extension Vercel.Path.V2.Sandboxes.Drives {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        projectId: String? = nil,
        limit: Double? = nil,
        cursor: String? = nil,
        sortBy: VercelContracts5.V2.Sandboxes.Drives.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        sortOrder: VercelContracts5.V2.Sandboxes.Drives.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.ListDrivesV1Reply {
        try await self.contract.v2.sandboxes.drives.list(
            VercelContracts5.V2.Sandboxes.Drives.Request.ListQuery(
                projectId: projectId,
                limit: limit,
                cursor: cursor,
                sortBy: sortBy,
                namePrefix: namePrefix,
                sortOrder: sortOrder,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

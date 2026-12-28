public import Vercel_Calls_1
import Vercel_Contracts_18
public import Vercel_Contracts_9
public import Vercel_Types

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
        sortBy: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortBy? = nil,
        namePrefix: String? = nil,
        sortOrder: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.List {
        try await self.contract.v2.sandboxes.drives.list(
            VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery(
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

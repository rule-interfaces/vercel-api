import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct AccessGroups: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var accessGroups: Vercel.Path.V1.AccessGroups { .init(contract: contract) }
}

extension Vercel.Path.V1.AccessGroups {
    public func list(
        projectId: String? = nil,
        search: String? = nil,
        membersLimit: Int64? = nil,
        projectsLimit: Int64? = nil,
        limit: Int64? = nil,
        next: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.List {
        try await self.contract.v1.accessGroups.list(
            VercelContracts4.V1.AccessGroups.Request.ListQuery(
                projectId: projectId,
                search: search,
                membersLimit: membersLimit,
                projectsLimit: projectsLimit,
                limit: limit,
                next: next,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        _ query: VercelContracts4.V1.AccessGroups.Request.CreateQuery,
        _ request: VercelContracts4.V1.AccessGroups.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Create {
        try await self.contract.v1.accessGroups.create(query, request)
    }
}

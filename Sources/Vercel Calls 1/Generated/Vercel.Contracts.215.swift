import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.AccessGroup {
    public struct Projects: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.AccessGroup {
    public var projects: Vercel.Path.V1.AccessGroup.Projects { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.AccessGroup.Projects {
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.List {
        try await self.contract.v1.accessGroups.projects.list(
            idOrName: self.idOrName,
            VercelContracts4.V1.AccessGroups.Projects.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts4.V1.AccessGroups.Projects.Request.CreateQuery,
        _ request: VercelContracts4.V1.AccessGroups.Projects.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Create {
        try await self.contract.v1.accessGroups.projects.create(idOrName: self.idOrName, query, request)
    }
}

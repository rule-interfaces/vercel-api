public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_1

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
    public func list(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.AccessGroups.Projects.Reply.List {
        try await self.contract.v1.accessGroups.projects.list(
            idOrName: self.idOrName,
            VercelContracts1.V1.AccessGroups.Projects.Request.ListQuery(limit: limit, next: next, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts1.V1.AccessGroups.Projects.Request.CreateQuery,
        _ request: VercelContracts1.V1.AccessGroups.Projects.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.CreateAccessGroupProjectReply {
        try await self.contract.v1.accessGroups.projects.create(idOrName: self.idOrName, query, request)
    }
}

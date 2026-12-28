import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

extension Vercel.Path.V1.AccessGroup {
    public struct Members: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.AccessGroup {
    public var members: Vercel.Path.V1.AccessGroup.Members { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.AccessGroup.Members {
    public func list(
        limit: Int64? = nil,
        next: String? = nil,
        search: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Members.Reply.List {
        try await self.contract.v1.accessGroups.members.list(
            idOrName: self.idOrName,
            VercelContracts4.V1.AccessGroups.Members.Request.ListQuery(limit: limit, next: next, search: search, teamId: teamId, slug: slug)
        )
    }
}

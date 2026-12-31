public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct AccessGroup: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1 {
    public func accessGroup(_ idOrName: String) -> Vercel.Path.V1.AccessGroup { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.AccessGroup {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.AccessGroups.Reply.Get {
        try await self.contract.v1.accessGroups.get(idOrName: self.idOrName, VercelContracts1.V1.AccessGroups.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        name: String? = nil,
        projects: [Vercel.Projects]? = nil,
        membersToAdd: [String]? = nil,
        membersToRemove: [String]? = nil
    ) async throws(Vercel.Failure) -> Vercel.UpdateAccessGroupReply {
        try await self.contract.v1.accessGroups.update(
            idOrName: self.idOrName,
            VercelContracts1.V1.AccessGroups.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts1.V1.AccessGroups.Request.Update(name: name, projects: projects, membersToAdd: membersToAdd, membersToRemove: membersToRemove)
        )
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.accessGroups.delete(idOrName: self.idOrName, VercelContracts1.V1.AccessGroups.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

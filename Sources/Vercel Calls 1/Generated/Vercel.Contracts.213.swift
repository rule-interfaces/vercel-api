import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types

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
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Get {
        try await self.contract.v1.accessGroups.get(idOrName: self.idOrName, VercelContracts4.V1.AccessGroups.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts4.V1.AccessGroups.Request.UpdateQuery,
        _ request: VercelContracts4.V1.AccessGroups.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Update {
        try await self.contract.v1.accessGroups.update(idOrName: self.idOrName, query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v1.accessGroups.delete(idOrName: self.idOrName, VercelContracts4.V1.AccessGroups.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}

public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public struct Permissions: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public var permissions: Vercel.Path.V1.Vcr.RepositoryStep.Permissions { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Permissions {
    public func list(projectId: String, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.VcrRepositoryPermissionList {
        try await self.contract.v1.vcr.repository.permissions.list(
            idOrName: self.idOrName,
            VercelContracts8.V1.Vcr.Repository.Permissions.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, teamId: teamId, slug: slug)
        )
    }

    public func create(
        _ query: VercelContracts8.V1.Vcr.Repository.Permissions.Request.CreateQuery,
        _ request: VercelContracts8.V1.Vcr.Repository.Permissions.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Permissions.Reply.Create {
        try await self.contract.v1.vcr.repository.permissions.create(idOrName: self.idOrName, query, request)
    }

    public func delete(
        _ query: VercelContracts8.V1.Vcr.Repository.Permissions.Request.DeleteQuery,
        _ request: VercelContracts8.V1.Vcr.Repository.Permissions.Request.Delete
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.vcr.repository.permissions.delete(idOrName: self.idOrName, query, request)
    }
}

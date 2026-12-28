import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr {
    public struct Repository: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Vcr {
    public var repository: Vercel.Path.V1.Vcr.Repository { .init(contract: contract) }
}

extension Vercel.Path.V1.Vcr.Repository {
    public func list(projectId: String, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.VcrRepositoryList {
        try await self.contract.v1.vcr.repository.list(VercelContracts8.V1.Vcr.Repository.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts8.V1.Vcr.Repository.Request.CreateQuery,
        _ request: VercelContracts8.V1.Vcr.Repository.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Reply.Create {
        try await self.contract.v1.vcr.repository.create(query, request)
    }
}

import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3
public import Vercel_Types_4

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
        try await self.contract.v1.vcr.repository.list(VercelContracts4.V1.Vcr.Repository.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, teamId: teamId, slug: slug))
    }

    public func create(projectId: String, name: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.CreateRepositoryReply {
        try await self.contract.v1.vcr.repository.create(
            VercelContracts4.V1.Vcr.Repository.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts4.V1.Vcr.Repository.Request.Create(projectId: projectId, name: name)
        )
    }
}

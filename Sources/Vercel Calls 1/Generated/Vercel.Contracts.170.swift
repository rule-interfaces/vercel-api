public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr {
    public struct RepositoryStep: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Vcr {
    public func repository(_ idOrName: String) -> Vercel.Path.V1.Vcr.RepositoryStep { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Reply.Get {
        try await self.contract.v1.vcr.repository.get(idOrName: self.idOrName, VercelContracts8.V1.Vcr.Repository.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func delete(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.vcr.repository.delete(idOrName: self.idOrName, VercelContracts8.V1.Vcr.Repository.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }
}

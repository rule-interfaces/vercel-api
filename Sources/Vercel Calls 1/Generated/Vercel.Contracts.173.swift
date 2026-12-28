public import JSON
import Vercel_Contracts_20
import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr.RepositoryStep.Permissions {
    public struct All: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Permissions {
    public var all: Vercel.Path.V1.Vcr.RepositoryStep.Permissions.All { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Permissions.All {
    public func delete(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.vcr.repository.permissions.all.delete(
            idOrName: self.idOrName,
            VercelContracts8.V1.Vcr.Repository.Permissions.All.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

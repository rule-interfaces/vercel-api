public import JSON
import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public struct Image: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let imageIdOrDigest: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public func image(_ imageIdOrDigest: String) -> Vercel.Path.V1.Vcr.RepositoryStep.Image { .init(contract: contract, idOrName: idOrName, imageIdOrDigest: imageIdOrDigest) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Image {
    public func get(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Images.Reply.Get {
        try await self.contract.v1.vcr.repository.images.get(
            idOrName: self.idOrName,
            imageIdOrDigest: self.imageIdOrDigest,
            VercelContracts8.V1.Vcr.Repository.Images.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }

    public func delete(projectId: String, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.vcr.repository.images.delete(
            idOrName: self.idOrName,
            imageIdOrDigest: self.imageIdOrDigest,
            VercelContracts8.V1.Vcr.Repository.Images.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug)
        )
    }
}

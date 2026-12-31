import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_4

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public struct Images: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public var images: Vercel.Path.V1.Vcr.RepositoryStep.Images { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Images {
    public func list(
        projectId: String,
        limit: Int64? = nil,
        cursor: String? = nil,
        untagged: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.VcrImageList {
        try await self.contract.v1.vcr.repository.images.list(
            idOrName: self.idOrName,
            VercelContracts4.V1.Vcr.Repository.Images.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, untagged: untagged, teamId: teamId, slug: slug)
        )
    }
}

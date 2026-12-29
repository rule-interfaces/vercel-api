public import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public struct Tags: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
    }
}

extension Vercel.Path.V1.Vcr.RepositoryStep {
    public var tags: Vercel.Path.V1.Vcr.RepositoryStep.Tags { .init(contract: contract, idOrName: idOrName) }
}

extension Vercel.Path.V1.Vcr.RepositoryStep.Tags {
    public func list(
        projectId: String,
        limit: Int64? = nil,
        cursor: String? = nil,
        sortBy: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortBy? = nil,
        sortOrder: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortOrder? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts4.V1.Vcr.Repository.Tags.Reply.List {
        try await self.contract.v1.vcr.repository.tags.list(
            idOrName: self.idOrName,
            VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery(projectId: projectId, limit: limit, cursor: cursor, sortBy: sortBy, sortOrder: sortOrder, teamId: teamId, slug: slug)
        )
    }
}

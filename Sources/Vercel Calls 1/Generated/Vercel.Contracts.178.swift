import Vercel_Contracts_20
public import Vercel_Contracts_8
public import Vercel_Types

extension Vercel.Path.V1.VercelCi {
    public struct RepositorySettings: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.VercelCi {
    public var repositorySettings: Vercel.Path.V1.VercelCi.RepositorySettings { .init(contract: contract) }
}

extension Vercel.Path.V1.VercelCi.RepositorySettings {
    public func get(
        provider: VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider,
        organizationId: String,
        repository: String,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get {
        try await self.contract.v1.vercelCi.repositorySettings.get(
            VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery(provider: provider, organizationId: organizationId, repository: repository, teamId: teamId, slug: slug)
        )
    }

    public func update(
        _ query: VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery,
        _ request: VercelContracts8.V1.VercelCi.RepositorySettings.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update {
        try await self.contract.v1.vercelCi.repositorySettings.update(query, request)
    }
}

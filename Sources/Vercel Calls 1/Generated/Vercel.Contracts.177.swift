public import Vercel_Contracts_5
import Vercel_Contracts_7
public import Vercel_Types_1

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
        provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider,
        organizationId: String,
        repository: String,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetVercelCiRepositorySettingsReply {
        try await self.contract.v1.vercelCi.repositorySettings.get(
            VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery(provider: provider, organizationId: organizationId, repository: repository, teamId: teamId, slug: slug)
        )
    }

    public func update(
        provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider,
        organizationId: String,
        repository: String,
        ciEnabled: Bool,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetVercelCiRepositorySettingsReply {
        try await self.contract.v1.vercelCi.repositorySettings.update(
            VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery(provider: provider, organizationId: organizationId, repository: repository, teamId: teamId, slug: slug),
            VercelContracts5.V1.VercelCi.RepositorySettings.Request.Update(ciEnabled: ciEnabled)
        )
    }
}

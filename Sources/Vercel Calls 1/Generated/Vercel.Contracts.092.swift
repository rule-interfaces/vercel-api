import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct SearchRepo: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var searchRepo: Vercel.Path.V1.Integrations.SearchRepo { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.SearchRepo {
    public func get(
        query: String? = nil,
        namespaceId: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.NamespaceId? = nil,
        provider: VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery.Provider? = nil,
        installationId: String? = nil,
        host: String? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.SearchRepo.Reply.Get {
        try await self.contract.v1.integrations.searchRepo.get(
            VercelContracts6.V1.Integrations.SearchRepo.Request.GetQuery(
                query: query,
                namespaceId: namespaceId,
                provider: provider,
                installationId: installationId,
                host: host,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

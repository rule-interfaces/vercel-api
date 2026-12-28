import Vercel_Contracts_20
public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct GitNamespaces: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var gitNamespaces: Vercel.Path.V1.Integrations.GitNamespaces { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.GitNamespaces {
    public func list(
        host: String? = nil,
        provider: VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery.Provider? = nil,
        viewerMetadata: Bool? = nil
    ) async throws(Vercel.Failure) -> [VercelContracts6.V1.Integrations.GitNamespaces.Reply.List] {
        try await self.contract.v1.integrations.gitNamespaces.list(VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery(host: host, provider: provider, viewerMetadata: viewerMetadata))
    }
}

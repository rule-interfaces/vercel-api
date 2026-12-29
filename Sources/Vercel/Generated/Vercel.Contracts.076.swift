public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Integrations: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var integrations: Vercel.Path.V1.Integrations { .init(contract: contract) }
}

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
        provider: VercelContracts3.V1.Integrations.GitNamespaces.Request.ListQuery.Provider? = nil,
        viewerMetadata: Bool? = nil
    ) async throws(Vercel.Failure) -> [VercelContracts3.V1.Integrations.GitNamespaces.Reply.List] {
        try await self.contract.v1.integrations.gitNamespaces.list(VercelContracts3.V1.Integrations.GitNamespaces.Request.ListQuery(host: host, provider: provider, viewerMetadata: viewerMetadata))
    }
}

public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.AiGateway.ByokCredentials {
    public struct List: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.AiGateway.ByokCredentials {
    public var list: Vercel.Path.AiGateway.ByokCredentials.List { .init(contract: contract) }
}

extension Vercel.Path.AiGateway.ByokCredentials.List {
    public func get(
        ownerId: String? = nil,
        providerSlug: String? = nil,
        includeDeleted: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeDeleted? = nil,
        decrypt: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.Decrypt? = nil,
        includeModelMappings: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeModelMappings? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get {
        try await self.contract.aiGateway.byokCredentials.list.get(
            VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery(
                ownerId: ownerId,
                providerSlug: providerSlug,
                includeDeleted: includeDeleted,
                decrypt: decrypt,
                includeModelMappings: includeModelMappings,
                teamId: teamId,
                slug: slug
            )
        )
    }
}

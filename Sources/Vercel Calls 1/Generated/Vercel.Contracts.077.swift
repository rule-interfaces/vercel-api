import Vercel_Contracts_20
public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V1 {
    public struct Drains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var drains: Vercel.Path.V1.Drains { .init(contract: contract) }
}

extension Vercel.Path.V1.Drains {
    public func list(
        projectId: String? = nil,
        includeMetadata: Bool? = nil,
        includeDeliveryStats: Bool? = nil,
        includeSecrets: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.List {
        try await self.contract.v1.drains.list(
            VercelContracts5.V1.Drains.Request.ListQuery(
                projectId: projectId,
                includeMetadata: includeMetadata,
                includeDeliveryStats: includeDeliveryStats,
                includeSecrets: includeSecrets,
                teamId: teamId,
                slug: slug
            )
        )
    }

    public func create(
        _ query: VercelContracts5.V1.Drains.Request.CreateQuery,
        _ request: VercelContracts5.V1.Drains.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Create {
        try await self.contract.v1.drains.create(query, request)
    }
}
